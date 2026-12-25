# Phase 9・10 リリース候補

ユーザーが承認したPhase 8構成はGitコミット `712c652` に記録済み。リリース候補は `dist/NCPDya-Release-Candidate.zip`（SHA-256 `53a41abf34481e8d00c1a94d058435e1a7ec51b380b6ed6de5d3e7a5923a4a5d`）。ゲーム本体への配置と候補版の最終実機検証は未実施。

## 変更

- **セーブ。** `PreventionSystem.IsSavingLocked` の既存結果を取得し、設定がONで、手配中かつ戦闘中でなく、警察システムが有効でロックされていない場合にだけ、このシステムのセーブ制限を解除する。ほかのセーブ制限やロード後の手配状態には介入しない。参照は `references/save-on-heat/…/SaveOnHeat.reds:1–21` と `references/vanilla/core/systems/preventionSystem.swift:331–353`。
- **エレベーター。** `LiftControllerPS.IsPlayerAuthorized` をラップし、設定ON・手配中・戦闘外・警察システム有効かつ非ロックのときに、バニラの親クラスと同じ `IsUserAuthorized(player.GetEntityID())` で判定する。電源、停止状態、各階のアクセス条件は元の処理に任せる。 `NCPDPPEOn()` は使用しない。参照は `references/vanilla/cyberpunk/devices/elevator/liftController.swift:282–287,607–661` と `references/vanilla/cyberpunk/devices/core/scriptableDeviceBasePS.swift:1925–1960`。
- **配布整理。** 窃盗経路の調査専用スクリプトと対象外乗員ごとの診断出力を除いた。試験用スクリプト、本体依存MOD、参考資料、コンパイル済みキャッシュはZIPの収録外。旧撤退キー7件は互換用に維持し、設定画面には出さない。

## 静的検証

| 項目 | 結果 |
|---|---|
| 隔離コンパイル | redscript 0.5.32。Browser Extensionと必須スクリプトを含む。RedIMGRetrieverあり・なしで終了コード0、警告・エラーなし。`build/rc/release-final.log` と `build/rc-image/release-final.log` |
| 翻訳・配布 | 英日62キーで合格。ZIP全18ファイルのCRCとソース一致を確認。アーカイブ内の専用6リソースを照合 |
| 設定と台帳 | Phase 8テスト版と `Config.reds`・`FineLedger.reds` がバイト一致。既存の保存キー、6地区の永続フィールド、新規設定を要求しない構成を確認 |
| 寿命と負荷 | 通報解除は死亡・離脱・終了、旧犯罪状態はセッショントークン失効、ブラウザリスナーは端末終了時に登録解除。保留清算はタイマー取消またはページ・セッション失効の確認で破棄。ここではコード経路を照合し、実機での残留や性能は未計測 |

配布・依存・既知の制約は [README.md](../README.md) を参照。撤退は中止、外部窃盗3種の互換パッチと頭上の個別進捗ゲージは保留。Save On Heat、同じリフト認証を改変するMOD、Thin Blue Lineとの併用はこの候補では未検証。

## 最終実機確認

1. 検証プロファイルに導入し、ロードログ、英日設定、旧設定値、セーブA→B→Aの地区別残高、撤退タブが表示されないことを確認する。
2. 手配中で戦闘外のセーブをON/OFFで比較する。戦闘中・クエスト制限中は解除されず、ロード後も台帳が維持されることを確認する。星の保存・復元はバニラ挙動として記録する。
3. 通常利用できるリフトを手配中にON/OFFで比較する。電源OFF、権限不足、クエスト専用階、戦闘中も試し、制限が維持されることを確認する。認証失敗時に状況によりバニラの手配時文言が出る可能性がある。
4. 通報とタイマー中断、地区限定の再発見、車両強奪、罰金清算を再確認する。ブラウザを閉じる、タイトルへ戻る、別セーブへ切り替える操作で、古い通報アイコンや保留清算が残らないことを確認する。
