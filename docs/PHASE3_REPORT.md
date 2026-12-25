# Phase 3 犯罪判定・合法化フィルター

対象は Cyberpunk 2077 PC 2.51。実機確認済みの Phase 2 基準コミットは `72ba76a`。既存の [Phase 2 検証記録](../tests/phase2/LEDGER_TEST.md) を維持した。Phase 3 は隔離コンパイル済みで、ユーザーによる実機テスト項目1〜4が合格した。

## 判定と内部データ

- **帰属と被害者**　被害者は `NPCPuppet`。攻撃・死亡のイベントは定義されたプレイヤーの instigator を要求する。撃破には直接の instigator がないため、撃破処理中にバニラが報酬処理へ渡したダメージ候補がプレイヤー1人の場合にだけ記録する。仲間や環境を経由する帰属、寄与者が複数いる場合は確定しない。
- **殺人候補**　`OnDeath(gameDeathEvent)` とプレイヤーへの帰属を使う。 `OnDefeated` と `HandleDefeated` は撃破として区別し、`OnDamageReceived` は正の実ダメージを暴行として記録する。死亡フラグや PreventionDamage の `isTargetKilled` は殺人確定に使わない。`ReadLatest` と `IsCivilianMurderCandidate` が後続処理用の入口。後者はプレイヤーに帰属する、保護対象外の市民の死亡だけを候補とする。通報・目撃・所持金・罰金台帳への処理は未接続。
- **地区**　既存の `NCPDyaDistrictResolver.Current` から、暴行・死亡イベントの受理時と撃破タスクが予約される前にプレイヤー地区を記録する。撃破の遅延処理では記録済みの値を使う。取得元はプレイヤーのバニラ地区スタックなので、遠隔攻撃で被害者自身の地区を保証できない。後続機能がこの値だけを根拠に遠隔事件を記帳することは想定しない。
- **重複・寿命**　被害者ごとに直近の攻撃時刻と、撃破・死亡の処理済み状態を持つ。時刻が同一または遡った攻撃を同一観測として扱い、撃破から後日の死亡は別に認める。復活で状態をリセットし、セッション終了時にトークンを破棄して旧状態を無効化する。状態は被害者に付随する非永続データで、サービスからNPC参照を保持しない。ポーリングやNPC走査はない。
- **診断**　`debugLog` がONの場合、被害者の最初の暴行と、確定できた撃破・死亡を `[NCPDya/Crime]` に記録する。連続ヒットや照会では同じログを繰り返さない。ログは判定の記録で、手配抑止の成否を示すものではない。

## 合法化の範囲

ユーザー指定に従い、所属の許可リストを持たず、市民・NCPD・保護対象を除いた戦闘員を対象とする。所属は被害者の分類情報として記録する。警察のリアクション、NCPD所属、市民のリアクション、群衆、商人、子どもを先に除外する。 `IsQuest`、ボス、子ども、プレイヤーの仲間、明示的な `TriggerPrevention` タグを保護対象として扱う。

戦闘員の肯定材料はギャング・企業・機械系の戦闘用リアクション。企業の受動型や乗車・睡眠などの曖昧な攻撃型プリセットは、装備中の武器を確認できる場合に限定する。武器を取る前の戦闘員や別のリアクションを使う戦闘員を取りこぼす可能性がある。MODやクエスト独自の保護フラグを網羅できる保証はない。合法化設定がOFF、戦闘員と判定できない、必要な対象が取得できない場合は既存の処理を通す。

## 手配経路とフック

| 経路 | 実装と制限 | バニラ参照元 |
|---|---|---|
| 攻撃の観測 | `ScriptedPuppet.OnDamageReceived` をラップ。被害者ごとの正の実ダメージとプレイヤーの instigator を確認してから、元の処理を呼ぶ | `references/vanilla/cyberpunk/puppet/scriptedPuppet.swift:2310–2335`、`references/vanilla/orphans.swift:29101` |
| ヒットからのダメージ要求 | `DamageSystem.SendDamageRequestToPreventionSystem` をラップ。プレイヤー起因の合法対象への要求作成だけを省く | `references/vanilla/cyberpunk/damage/damageSystem.swift:1317–1351` |
| 死亡・撃破・報酬 | `ScriptedPuppet.OnDeath` / `OnDefeated` / `OnResurrect` で観測。 `HandleDeath` と `HandleDefeated` の同期的な呼び出し中に限り、`GameObject.CheckIfPreventionShouldReact` で合法対象かつ候補がプレイヤー1人の犯罪スコア要求を省く。報酬、アニメーション、死亡処理は元の処理を使う | `references/vanilla/cyberpunk/NPC/NPCPuppet.swift:3033–3049`、`references/vanilla/cyberpunk/puppet/scriptedPuppet.swift:282–301,2143–2152,2266–2278`、`references/vanilla/core/entity/gameObject.swift:1231–1290,1331–1340` |
| 警察の刺激判定 | `ReactionManagerComponent.ShouldPreventionReact` をラップ。被害者付きの違法行動刺激で合法対象を確認し、明示された攻撃者またはバニラの `IllegalAction` の発信元がプレイヤーである場合に限る。立入違反の判定は維持する | `references/vanilla/core/components/scriptComponents/reactionComponent.swift:30–32,1462,4473–4510,4630–4647`、`references/vanilla/core/components/stimBroadcasterComponent.swift:197–209,432–435` |
| 犯罪スコアへの別入力 | `OnDamageInput`、スコア計算、クエスト用 `RewardPlayerWithCrimeScoreEffector` は維持。報酬・クエストを含む共通入力を被害者の分類だけで抑止できない | `references/vanilla/core/systems/preventionSystem.swift:891–973,2045–2124`、`references/vanilla/core/gameplay/effectors/rewardPlayerWithCrimeScoreEffector.swift:8–9` |
| 戦闘開始 | 共通要求は維持。ダメージ由来の入口は警察または `TriggerPrevention` で、このフィルターの保護範囲。共通要求にはAI・タレット由来の別経路もある | `references/vanilla/cyberpunk/puppet/scriptedPuppet.swift:2329–2331`、`references/vanilla/core/systems/preventionSystem.swift:2744,3025–3043,3584–3593` |
| 目撃要求 | `CrimeWitnessRequestToPreventionSystem` は犯罪者座標しか渡さないので維持。AIの反応と車両の経路が共有する。銃声や立入違反、対象が渡らない刺激も維持 | `references/vanilla/core/systems/preventionSystem.swift:2756–2767,3595–3600`、`references/vanilla/cyberpunk/ai/Tasks/aiStimReactionTask.swift:797`、`references/vanilla/core/components/scriptComponents/vehicleComponentPS.swift:1157` |

分類APIの根拠は `scriptedPuppet.swift:1335–1418,3013–3015`、`orphans.swift:4475–4560,16773–16864` と `cyberpunk/devices/core/gameplayEffects/filters.swift:25–41`。後者はリアクション型を使うバニラの例で、Phase 3の分類と同一条件ではない。セッション通知の根拠は [RESEARCH.md](RESEARCH.md) 第2.6節。元の手配度・既存追跡・車両窃盗処理を直接変更するフックはない。

## ビルドと回帰

- 翻訳キー検査は46キー・2言語で合格。追加のプレイヤー向けUIはない。
- redscript 0.5.32 の隔離コンパイルはRedIMGRetrieverのスクリプトあり・なしで両方とも終了コード0、警告・エラーなし。ログは `build/phase3-image/phase3-final.log` と `build/phase3/phase3-final.log`。
- Phase 2テストZIPの8ファイルはすべて現行ソースとバイト単位で一致した。設定登録、翻訳、地区解決、台帳の永続スキーマを維持した。Phase 3の静的確認では、新規永続データ、Heat変更、台帳加算、目撃要求の共通入口への介入がないことを照合した。Phase 3導入後の実機回帰は未検証。
- Vortex用 `dist/NCPDya-Phase3-Test.zip` は `r6/` 直下にスクリプト9本と既存のカード定義・派生PNGを収録。CRCと収録内容を照合済み。SHA-256 は `b41c13ac4e332398791cc1cd49df836c354000e3c605e10fc874267bf6d82bcf`。

## 実機確認手順

検証用プロファイルで Phase 2 テスト版と補助コンソールZIPを無効化し、Phase 3 テストZIPを有効にする。各ケースは同じ開始セーブから実施し、デバッグログが読める環境では `debugLog` をONにする。 `kind=1/2/3` は暴行・撃破・死亡、`class=0/1/2/3/4/5` は不明・市民・ギャング・企業戦闘員・警察・その他。ゲーム状態、手配度、該当する `[NCPDya/Crime]` の行、開始セーブとON/OFFを記録する。

1. **帰属と死亡**　市民に非致死の攻撃を行い、暴行、非致死撃破、撃破後の死亡を順に確認する。死亡は実際に死亡した時点で一度だけ記録されること。他NPCが最終打を与えた被害者でプレイヤー死亡事件と誤記録されないこと。
2. **合法化ON/OFF**　ギャング、アラサカ、ミリテク、他の戦闘員、企業非戦闘員、市民、警官、保護対象で非致死攻撃・死亡を比較する。同じ試験をOFFでも行い、既存の手配が消えないことを確認する。バニラでも手配が発生しない対象は、単独では抑止成功の証拠にしない。
3. **巻き添え・別経路**　同じ攻撃で合法化対象と一般市民に当て、被害者ごとに判定されることを確認する。警備区域の立入、車両窃盗、既存の手配、周囲の銃声に由来する手配を別々に観測する。手配が残る場合は、どの経路かを特定できる範囲で記録する。
4. **地区・寿命・Phase 2回帰**　地区境界付近で被害者ごとのログの地区を記録し、撃破処理が遅れても受理時のスナップショットが使われることを確認する。ロード・タイトル復帰・ニューゲームで前セッションの事件が引き継がれず、既存台帳のセーブ別残高とRCF設定が維持されることを確認する。

## 実機検証結果

ユーザーから、項目1〜4がすべて正常に完了したとの報告を受けた。

| 項目 | 結果 |
|---|---|
| 1. 帰属と死亡 | 合格 |
| 2. 合法化ON/OFF | 合格 |
| 3. 巻き添え・別経路 | 合格 |
| 4. 地区・寿命・Phase 2回帰 | 合格 |

個別のログや経路別の内訳は未報告。各フックの到達順、装備・リアクションが変化する個別NPC、遠隔被害の被害者側地区、MODやクエスト独自の保護、共通目撃要求を経由する手配は、試験全体の合格から個別の動作を確定しない。目撃者探索と通報は Phase 4 の範囲。

## ギャング殺害で手配される経路の修正

- `IsCharacterGanger()` をギャングの判定に加えた。ギャングに限り `TriggerPrevention` タグ単独では合法化の除外理由としない。市民・警察・群衆の除外と、クエスト対象・ボス・子ども・仲間の保護は維持する。`IsEnemy()` は中立の非市民も含むため、この修正の対象条件には使わない。根拠は `scriptedPuppet.swift:1350–1355,1409–1411,1573–1575`。
- タグ付きNPCへのダメージと対プレイヤー戦闘から手配を開始する2つの判定にも合法化を適用する。死亡・撃破時は、ダメージ候補が複数でも合法化対象の警察通知だけを抑える。殺害・撃破の帰属と報酬の処理は従来どおり。根拠は `preventionSystem.swift:2997–3043`、`scriptedPuppet.swift:2329–2331`、`aiCoreTasks.swift:344–351`、`gameObject.swift:1272–1288,1331–1340`。
- 報告時の設定ファイルでは合法化・警官による再発見がON、デバッグがOFF。どの経路が実際に発火したかは未確定。Crowd Gangersが非敵対の管理NPCを市民扱いする設定は、そのMODの犯罪判定に影響する。再現確認は手配ゼロ・当該地区の罰金残高ゼロのセーブから、同じNPCと攻撃方法で合法化ON/OFFを比較する。
