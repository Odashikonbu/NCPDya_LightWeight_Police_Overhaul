# Phase 1C 設定仕様

Phase 1B の `debugLog`（Bool、既定OFF）と、MOD登録ID `NCPDya` を維持した。[仕様書](SPECIFICATION.md) の第2〜6節、第8〜10節と[設計書](ARCHITECTURE.md) の Config に対応する。以下の20項目（Bool 9件、Int32 11件）はユーザー承認済み。

## 設定項目

| グループ（英語 / 日本語） | 項目（英語 / 日本語） | 保存キー | 型と初期値 | 値域 |
|---|---|---|---|---|
| Fines / 罰金 | District Fines / 地区別罰金 | `districtFinesEnabled` | Bool・OFF | ON/OFF |
| 罰金 | Fine Cap per District / 地区ごとの罰金上限 | `districtFineCap` | Int32・10,000 €$ | 1〜100,000 €$ |
| 罰金 | Murder Fine / 殺人の罰金 | `murderFine` | Int32・1,000 €$ | 0〜100,000 €$ |
| 罰金 | Vehicle Theft Fine / 車両窃盗の罰金 | `vehicleTheftFine` | Int32・250 €$ | 0〜100,000 €$ |
| 罰金 | Police Killing Fine / 警官殺害の罰金 | `policeKillingFine` | Int32・1,500 €$ | 0〜100,000 €$ |
| Crimes and Witnesses / 犯罪と目撃者 | Police Recognition / 警官による再発見 | `policeRecognitionEnabled` | Bool・OFF | ON/OFF |
| 犯罪と目撃者 | Civilian Murder Reports / 市民による殺人の通報 | `murderReportsEnabled` | Bool・OFF | ON/OFF |
| 犯罪と目撃者 | Reporting Time / 通報にかかる時間 | `murderReportSeconds` | Int32・5秒 | 1〜60秒 |
| 犯罪と目撃者 | Legalize Attacks on Gang Members and Corporate Combatants / ギャング・企業戦闘員への攻撃を合法化 | `legalizeCombatantAttacks` | Bool・OFF | ON/OFF |
| 犯罪と目撃者 | Vehicle Theft Mod Integration / 車両窃盗MODとの連携 | `vehicleTheftIntegrationEnabled` | Bool・OFF | ON/OFF |
| Police Withdrawal / 警察撤退 | Temporary Police Withdrawal / 警察の一時撤退 | `policeWithdrawalEnabled` | Bool・OFF | ON/OFF |
| 警察撤退 | Withdrawal Threshold at Wanted Level 1–5 / 手配度★1〜★5の撤退閾値（各1項目） | `withdrawalThreshold1` 〜 `withdrawalThreshold5` | Int32・順に3、6、10、15、20人 | 各1〜100人 |
| 警察撤退 | Withdrawal Duration / 撤退時間 | `withdrawalSeconds` | Int32・60秒 | 1〜300秒 |
| Quality of Life / 利便性 | Allow Saving While Wanted / 手配中のセーブを許可 | `allowSaveWhileWanted` | Bool・OFF | ON/OFF |
| 利便性 | Allow Elevators While Wanted / 手配中のエレベーター利用を許可 | `allowElevatorsWhileWanted` | Bool・OFF | ON/OFF |
| Debug / デバッグ | Enable Debug Logging / デバッグログを有効にする | `debugLog` | Bool・OFF（承認済み） | ON/OFF |

## 実装した設定仕様

- 5グループをRCFのタブに割り当て、すべてのトグルを既定OFFにした。
- 整数スライダーの刻みは1。個別罰金は0 €$から、地区ごとの上限は1 €$から。setterでも同じ範囲に収める。
- 車両窃盗連携トグルは、後続フェーズの対応MODアダプター向け。仕様書第5節のバニラの窃盗由来の手配成立を扱う部分は地区別罰金の設定に従う。
- 目撃者通報と進捗ゲージは一体。今回の設定は通報トグルと通報時間を提供する。

## 後続フェーズで決める仕様

- 罰金上限を引き下げた場合の既存残高と、NCPD管轄外・地区不明の扱い。
- 市民通報と警察の直接認知それぞれの罰金成立条件、通報経過中の設定変更、セーブ・ロード時の通報状態。
- 再発見時の手配度と、撤退中に再発見された場合の扱い。
- 窃盗で手配度が増えない場合の成立条件、複数アダプターの併用と優先順位。
- 星別閾値に相互の大小制約を設けるかどうか、集計対象、撤退の成立条件、撤退中の設定変更・再ロード。Phase 1Cでは各項目の範囲だけを検証する。

詳しい未決事項は [SPECIFICATION.md](SPECIFICATION.md) の各節を参照。

## 項目説明の英日対照

説明は各設定に対応する将来の機能を表す。Phase 1C の変更・復元・リセットは設定値だけを操作する。

| 項目 | English | 日本語 |
|---|---|---|
| 地区別罰金 | Track fines separately for each district. | 地区ごとに罰金を記録します。 |
| 地区ごとの罰金上限 | Set the maximum fine balance for each district, in eurodollars. | 地区ごとの罰金残高の上限を、ユーロドルで設定します。 |
| 殺人の罰金 | Set the fine for killing a civilian, in eurodollars. | 一般市民を殺害した場合の罰金を、ユーロドルで設定します。 |
| 車両窃盗の罰金 | Set the fine for vehicle theft that triggers a wanted response, in eurodollars. | 手配につながった車両窃盗の罰金を、ユーロドルで設定します。 |
| 警官殺害の罰金 | Set the fine for killing a police officer, in eurodollars. | 警官を殺害した場合の罰金を、ユーロドルで設定します。 |
| 警官による再発見 | Let NCPD officers initiate a pursuit when they spot you in a district where you owe fines. | 未払いの罰金がある地区でNCPDの警官に発見されると、手配されます。 |
| 市民による殺人の通報 | Allow civilian witnesses to report a murder to the police. | 殺人を目撃した一般市民が警察に通報できるようにします。 |
| 通報にかかる時間 | Set how many seconds a witness takes to complete a report. | 目撃者が通報を完了するまでの秒数を設定します。 |
| ギャング・企業戦闘員への攻撃を合法化 | Exempt attacks on gang members and corporate combatants from the mod’s crime rules. | ギャングと企業戦闘員への攻撃を、このMODの犯罪判定から除外します。 |
| 車両窃盗MODとの連携 | Use confirmed theft-related wanted events from supported vehicle theft mods. | 対応MODで発生した、車両窃盗に由来する手配を罰金判定に利用します。 |
| 警察の一時撤退 | Allow the police to withdraw temporarily during a pursuit when officer losses reach the threshold. | 追跡中に警官の死者数が基準に達すると、警察が一時撤退します。 |
| 手配度★1〜★5の撤退閾値 | Set the number of officer deaths required for withdrawal at wanted level {0}. | 手配度★{0}で警察が撤退するまでに必要な警官の死者数を設定します。 |
| 撤退時間 | Set how long the police withdraw, in seconds. | 警察が一時撤退する秒数を設定します。 |
| 手配中のセーブを許可 | Remove the saving restriction caused by police pursuit. | 警察の手配によるセーブ制限を解除します。 |
| 手配中のエレベーター利用を許可 | Remove the elevator restriction caused by police pursuit. | 警察の手配によるエレベーター利用制限を解除します。 |

星別の説明は表の {0} に星の数を入れた文を5件用意し、RCFには個別の翻訳キーをそのまま渡す。デバッグログの説明は既存の翻訳を使用する。

## 設定基盤への反映

RCFの `DVRCF_SchemaBuilder.Toggle` と整数モードの `Slider` を使用した。参照元は `references/redscript-config-framework/r6/scripts/RedscriptConfigFramework/DVRCF_Schema.reds`。`DVRCF_Store.reds` が復元・リセット時に呼ぶ Provider の `SetInt` で値を範囲内に収める。登録と保存・復元は既存の経路を使用する。

カテゴリ・ラベル・説明には既存の英日パッケージで対になる `NCPDya-Settings-…` キーを使う。既存のデバッグ翻訳キーを維持する。表にある型で独自選択肢は不要。実機の日本語 UI で「手配度」「セーブ」などの用語と表示幅を確認する。既存の `debugLog` を含む Phase 1B の保存データからの復元と、新規項目の既定値を移行時に検証する。

## RCF カード

RCFの公式カード定義は `<modId>.card.json` の `image`。ユーザー承認済みの公式PNGから作成済みの派生PNGを使用する。任意プラグインの RedIMGRetriever のスクリプトあり・なしで現行コードの隔離コンパイルに成功した。Phase 1BのZIPはスクリプトのみで、カード表示は実機検証待ち。確認手順と配置先は [ASSETS.md](ASSETS.md) を参照。
