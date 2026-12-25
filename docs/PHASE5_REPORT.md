# Phase 5 警官による地区別再発見

Cyberpunk 2077 PC 2.51。実機確認済みの Phase 4 基準コミットは `2a4ed01`。Phase 5 は実装・隔離コンパイル済みで、ユーザーによる実機確認の手順1〜4が合格した。

## 視認・起動・重複防止

- `ReactionManagerComponent.OnSenseVisibilityEvent` を `@wrapMethod` でラップし、既存処理を先に実行する。視認成立（`isVisible=true`）かつ対象がプレイヤーの場合だけ処理する。プレイヤーから警官が見えているか、距離、定期検索は使わない。
- 活動中の `NPCPuppet` でバニラの `IsPrevention()` とキャラクターレコードの `Affiliation().Type() == gamedataAffiliation.NCPD` の両方を要求する。クエスト、ボス、仲間、明示的な `TriggerPrevention` タグを持つ対象は保守的に除外する。タグ付きの一部NCPDも対象外になり得る。
- RCFの `districtFinesEnabled` と `policeRecognitionEnabled` の両方がON、現在地区が管轄内、当該地区の `ReadBalance` が成功し残高が正の場合に限る。経済条件はこの残高の有無だけ。台帳への書き込みは行わない。
- 手配ゼロ・追跡なし・`CanPreventionReactToInput` を確認する。同期的に既存の `OnCombatStartedRequest` に通常形式の要求を渡し、バニラの `HeatPipeline` でゼロから1段階の起動を求める。バニラのシーン制限や最小・最大手配度が適用されるため、星1を直接設定する処理は行わない。手配が始まった場合だけ、最初の視認者の登録を既存の `RegisterAsViewerToPreventionSystem` に渡す。
- 起動はキューに積まず、その場で実行する。同期処理中の再入を非永続フラグで防ぎ、処理後すぐに解除する。星が立った後の視認は既存追跡の判定で止まる。警官の参照、タイマー、永続敵対フラグは保持しない。Phase 7ではこの起動入口で撤退状態を判定できる。

## 参照と互換性

| API・経路 | 参照元と判断 |
|---|---|
| 視認成立 | `references/vanilla/core/components/scriptComponents/reactionComponent.swift:507–524`、`references/vanilla/orphans.swift:25561–25569`。既存の視認イベントと `isVisible` を使用 |
| 警察・知覚の制約 | `references/vanilla/core/systems/preventionSystem.swift:1129–1145,3560–3582`。クエスト等の入力制約を維持し、星ゼロではバニラの視認者登録が終了する点を考慮 |
| 手配起動 | `references/vanilla/core/systems/preventionSystem.swift:2121–2124,2141–2159,2744–2754,3584–3593`。既存の戦闘開始ハンドラーを使用し、`SetWantedLevel` や直接の星変更は使わない |
| 参考MOD | NCPD Duty Expansion の `CrimeSystem/ReportingSystem.reds:14–62` と `CrimeSystem/NewDuties.reds:186–201`、`StickyNCPD/StickyNCPD.reds:237`。検索による候補、保存された星、敵対評価の各仕組みを比較し、Phase 5では持ち込まない |

同じ視認イベントや戦闘開始ハンドラーを拡張するMODのフック順によっては、視認イベントが届かなかったり、起動結果が変わったりする。NCPD Duty Expansion等との併用は実機未検証。Phase 4の通報や合法化フック、設定・台帳は変更していない。

## 検証とZIP

- 翻訳検査は46キー・2言語で合格。追加のゲーム内通知はない。
- 隔離コンパイルはRedIMGRetrieverなし・ありとも成功。警告・エラーなし。ログは `build/phase5/compile.log` と `build/phase5-image/compile.log`。
- Phase 4の配布物12ファイルとバイト一致し、追加は `PoliceRediscovery.reds` のみ。起動の各ガードと、追加の罰金・手配上書き・永続フィールド・定期処理がないことを静的に確認した。実機回帰は未確認。
- `dist/NCPDya-Phase5-Test.zip` はVortex用。ZIP直下の `r6/` にスクリプト11本と既存カード2本を収録し、CRCとソースとの一致を確認した。SHA-256 `beab3ee0926e67d77451436547a3b6541d48701b0bbdd6d2f7b6676751024505`。

## 実機確認

検証用プロファイルでPhase 4をPhase 5テストZIPに置き換える。競合し得る警察MODは単独構成で合格した後に比較する。 `debugLog` をONにすると、再発見で起動した場合に `[NCPDya/Rediscovery] district=… heat=…` を1行出す。

1. 罰金のある地区Aと残高ゼロの地区Bを用意する。両設定をONにし、手配ゼロでAの一般NCPD警官の正面へ出る。視認前や遮蔽物越しでは新規手配なし、視認時は原則星1で、残高は増加しないことを確認する。
2. B、管轄外、ニューゲームの残高ゼロ、別セーブで同じ試験を行う。市民・ギャング・企業戦闘員、クエスト専用警官、特殊シーンでも独自手配が発生しないことを確認する。
3. 地区別罰金、再発見をそれぞれ単独でOFFにし、既存のバニラ対応は残ることを確認する。複数の警官に同時に見つかった場合と、すでに手配中の場合に、独自の起動ログが重複せず、手配度が上書きされないことを確認する。
4. セーブA→B→A、タイトル復帰、完全再起動後に残高を確認する。Phase 4の通報・中断・罰金、Phase 3の合法化が以前と同様に動作することを確認する。

### 実機検証結果

ユーザーから手順1〜4を確認し、問題なかったとの報告を受けた。

| 手順 | 実機結果 |
|---|---|
| 1. 罰金がある地区での視認と再発見 | 合格 |
| 2. 残高ゼロ・管轄外・対象外NPCなどの除外 | 合格 |
| 3. 設定OFF・複数警官・既存手配 | 合格 |
| 4. セーブ分離とPhase 3・4の回帰 | 合格 |

個別ログや警察MODの併用条件は未報告。今回の実機合格と、他MODとの組み合わせの検証は区別する。
