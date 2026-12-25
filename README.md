# NCPDya - Lightweight Police Overhaul

Cyberpunk 2077 PC 2.51 向けの警察オーバーホール。犯罪への対応を、セーブ単位の地区別罰金、一般市民の通報、NCPDの再発見、ゲーム内ブラウザでの罰金清算につなげる。英語・日本語に対応する。

## 導入

1. Cyberpunk 2077 PC 2.51 に対応する **RED4ext、redscript、Codeware、Redscript Config Framework、RedFunctions、Input Loader、Browser Extension** を導入する。隔離コンパイルで使った redscript は0.5.32、RCFは3.4.3系、RedFunctionsはRCFの要求に従い0.24.0以上。Browser Extensionは0.9.7系の参照資料を使用した。
2. Vortexで `NCPDya-Release-Candidate.zip` を導入し、残っているNCPDyaの旧テスト版とコンソール補助パッケージを無効にする。ZIP直下の `r6/` と `archive/` がゲームルートへ配置される。依存MODは別途導入する。
3. ゲームを再起動し、タイトルまたはポーズ画面のRCFでNCPDyaを設定する。ゲーム内ブラウザのホームから「NCPD罰金清算フォーム」を開ける。

## オプションと既知の制約

- RedIMGRetriever 0.6.2対応環境ではRCFに画像カードを表示する。未導入時はRCF標準の頭文字表示。CET、Mod SettingsはNCPDyaの必須依存に含めない。
- 警察撤退のPhase 7は中止した。Thin Blue Lineは任意の独立MODとして併用できる方針。NCPDyaから専用の連携は行わず、今回の候補版での組み合わせは未検証。
- Anti-Theft Measures、Midnight Acquisition、Grand Theft Night Cityとの専用互換パッチは保留中。罰金を加算できる車両強奪は、NCPDyaの乗員通報で追跡が起動した事件に限る。
- 通報中の電話アイコンは実装済み。NPCごとの進捗ゲージは保留。原因を識別できない既存の手配経路は維持する。
- 手配中のセーブとエレベーター利用は別々の設定で、既定OFF。戦闘中の解除は行わず、通常の機器認証や動力制限は維持する。同じ箇所をフックするSave On Heat等との併用は未検証。

このZIPはリリース候補。最終実機検証の手順と残件は [PHASE9_10_REPORT.md](docs/PHASE9_10_REPORT.md) を参照。
