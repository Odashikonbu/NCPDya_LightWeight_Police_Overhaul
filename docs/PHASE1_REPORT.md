# NCPDya - Lightweight Police Overhaul ｜ Phase 1 最小構成の検証報告

Cyberpunk 2077 PC 2.51 ｜ **Phase 1 完了。Phase 1D の結果は第7節**

[Phase 0 調査書の9節](RESEARCH.md#plan) を基に、翻訳キー4件とデバッグ設定1項目を実装した。実機試験はユーザーが担当した。

## 1. 実装した範囲

### Phase 1B の実機結果

ユーザーによる実機検証は全16項目合格。ローカライズ基盤、RCFへの設定登録、設定の保存・復元が承認された。[Phase 1B の検証手順](PHASE1B_CHECKLIST.md) に対応するテストZIPは `NCPDya-Phase1A-Test.zip`（SHA-256 `3b03a75fd7d708d74422c6ace007e5d706123fa04cc2fc943a04b35f09a44e49`）。このZIPの検証範囲は redscript 4本。カード画像の実機結果は別途確認する。

以下の記録は主に Phase 1A の時点での実装・検証を記述している。

追加で [RCF カード用の画像と登録ファイル](ASSETS.md) を作成した。スクリプトに変更はなく、下記のコンパイル結果は画像表示を保証しない。カードの実機確認は未実施。

| 成果物 | 内容 |
|---|---|
| [Core/Config.reds](../src/r6/scripts/NCPDya/Core/Config.reds) | セッションイベントからの登録、RCF の設定スキーマ、Bool の取得と変更、登録時の任意診断 |
| [Localization/Provider.reds](../src/r6/scripts/NCPDya/Localization/Provider.reds) | Codeware の Provider。英語を基準に UI 言語からパッケージを選択 |
| [English.reds](../src/r6/scripts/NCPDya/Localization/English.reds)・[Japanese.reds](../src/r6/scripts/NCPDya/Localization/Japanese.reds) | 正式名、デバッグカテゴリ、ログの切替、説明の4キー。正式名は両言語で共通 |
| [check_localization.py](../tests/check_localization.py) | Python 標準ライブラリによる翻訳・対応表・参照の検査 |
| [LOCALIZATION.md](LOCALIZATION.md) | 翻訳の修正・追加・検査・再起動の手順 |

設定 ID は `NCPDya`、保存キーは `debugLog`、初期値は false。保存キーを表示言語から独立させた。設定の復元と変更は Provider の Bool だけに反映する。RCF の登録説明欄は空にし、項目説明は翻訳対象の `Tip` に渡した。未確定の金額や他機能の初期値は定めていない。独自のファイル入出力、翻訳キャッシュ、言語監視、ポーリング、ゲームメニューへのラップはない。地区・罰金・警察・ブラウザへの処理は含まない。

## 2. 使用した API と登録順

以下の参照元は [RESEARCH.md 第2節](RESEARCH.md#localization) の略号に従う。C は `references/codeware/`、K は `references/codeware-wiki/`、V は `references/vanilla/`、R は `references/redscript-config-framework/r6/scripts/RedscriptConfigFramework/`。導入版との差は3節に記す。

| 処理 | API・参照元 |
|---|---|
| パッケージ供給 | `C/scripts/Localization/Module/ModLocalizationProvider.reds:21–67` の `GetPackage(CName)`、`GetFallback()` と継承した `OnAttach()`。同ディレクトリの `ModLocalizationPackage.reds:26–73` の `DefineTexts()`、`Text(String, String)`。言語コードは `C/src/Red/Shared/Localization.hpp:13,19` |
| プレイヤー生成前の翻訳 | `C/src/App/Localization/LocalizationService.cpp:4–105` に派生型の列挙と `GetOnScreenEntries`。セッション側は `C/scripts/Localization/LocalizationSystem.reds:36–65,95–118,132–216,238–246` の登録・英語→対象言語のマージ・`GetText`。両方のパッケージはプレイヤーと設定に依存しない |
| 起動時の購読 | `K/Home.md:5–28,85–93,186–187`、`C/src/App/Scripting/ScriptableServiceContainer.cpp:14–44`、`C/src/App/Callback/CallbackSystem.cpp:42–49,113–128,140–174`。状態を持たない `ScriptableService.OnLoad` で `GameInstance.GetCallbackSystem().RegisterCallback` を2件登録。サービスからの登録は Codeware がセッションをまたいで維持するためロードごとの再購読は行わない |
| タイトル判定 | `C/scripts/Callback/CallbackSystemEvent.reds:1–2` の `GetEventName()`、`V/orphans.swift:64900,64942–64947` の `RegisterCallback` と `GameSessionEvent.IsPreGame()`。後者の情報源は `C/src/App/Callback/Events/GameSessionEvent.hpp:11–30`。実環境の `r6/scripts/Audioware/Service.reds:3–27` にも Start と Ready を同じコールバックで受ける例がある。Audioware は依存に含めていない |
| 設定登録 | `R/DVRCF_Registry.reds:6–48,63–73,100–122`。現在の `DVRCF_Registry.Get(gi)` → `GetEntry("NCPDya")` → 必要時だけ `DVRCF.Register(gi, modId, displayName, description, provider)`。同じ ID のキャッシュを実 Provider に更新し、RCF が `fromCache` を解除する |
| 設定 UI | `R/DVRCF_Provider.reds:9–18,53–57`、`R/DVRCF_Schema.reds:67–144,328–345` の `BuildSchema`、`New`、`Tab`、`Group`、`Toggle`、`Tip`、`Build`。`R/DVRCF_HubPopup.reds:1253–1276,3176–3218` で RCF 内部の `LocalizeSchema` → `Loc` → Codeware `GetText`。表示の都度、新しいスキーマを返し、翻訳前のキーを渡す |
| 設定保存・復元 | 登録 → `R/DVRCF_Store.reds:118–155,197–225,251–279,354–378` の同期・初期値捕捉・既存値の `SetBool` → `OnSettingsRestored`。UI 変更は `R/DVRCF_HubPopup.reds:7638–7646`、離脱時は同659–698行の `PersistActive` → `R/DVRCF_Store.reds:380–412` の `PersistFrom` → `GetBool`。保存成否の実測は未実施 |
| 診断 | `V/orphans.swift:20556,24336,55032` の `GetLocalizedText`、`GetGameInstance`、`FTLog`、`V/cyberpunk/player/player.swift:2–7` の `GetPlayer`。復元後の設定が ON のときだけ登録直後に1行を出す。プレイヤーの有無は診断用で登録条件にしていない |

### 初回タイトルに関する実装判断

RCF の通常の登録例は Ready 時だが、未生成のキャッシュから初回の一覧を構成できず、タイトルで Ready が間に合う保証もない。実機で順序を観測できていないため、[調査書2.4節](RESEARCH.md#localization) の **タイトルに限った Start 登録案を暫定採用** した。Ready だけで十分かどうかは未判定。実測に応じて見直す。

| イベントまたは状態 | 今回の処理 |
|---|---|
| タイトルの `Session/Start` | プレイヤーや設定キャッシュの有無を待たず、現在のレジストリへ登録を試みる |
| プレイ中の `Session/Start` | 登録せず Ready を待つ |
| `Session/Ready` | タイトル・プレイとも同じ判定を行う。Start でレジストリがなかった場合にも再試行できる |
| 実 Provider 登録済み | 同 ID の有効な非キャッシュ登録があれば終了。サービスに登録済みフラグや前セッションの Provider を保持しない |
| キャッシュ由来の登録のみ | 実 Provider で同 ID を更新。RCF に保存値の復元を委ねる |
| レジストリ未生成 | そのイベントでは終了。以降の対象イベントがなければ未登録のまま。定期再試行はしない |

## 3. コンパイル環境と結果

実環境を読み取り、プロジェクト内の Git 除外済み `build/phase1/` に必要な入力だけを複製した。ゲーム本体側のキャッシュは上書きしていない。

| 対象 | 照合結果 |
|---|---|
| ゲーム | 既存の RED4ext ログ（2026-12-24）で Product version 2.51。元の `r6/cache/final.redscripts` は 19,283,507 bytes。SHA-256 は `33B46AAF9C053C78314AA4A65780FAD6C3DF12E0272BF5856E648855CF5C5F25` |
| redscript | 導入済みの `scc.exe` と `scc_lib.dll` の SHA-256 がローカルの redscript 0.5.32 配布物とそれぞれ一致 |
| Codeware | 実環境 1.22.4 の配布用スクリプト5本。調査時の Git 版 1.22.5 との差がある。導入版 `Codeware.Localization.reds:120–157,235–264,338–379` に必要なマージ処理・基底クラス・メソッドを確認 |
| RCF | 同梱履歴 3.4.3 相当。提供資料と実環境の `.reds` 48本は相対パスごとに SHA-256 一致 |
| RedFunctions | 既存ログで 0.25.1。`r6/scripts/RedFunctions` と 2.51 用マーカーの計24本を使用 |
| RED4ext / Input Loader | 実環境は 1.32.3 / 0.2.7。今回の隔離コンパイルではゲームやプラグインを起動していない |

依存だけの77本に、最小構成の4本を追加して81本で検証した。CET、Mod Settings、Browser Extension、車両・警察 MOD をコンパイル入力に含めていない。再現時は隔離ディレクトリに `engine/tools/` のコンパイラ2ファイル、`r6/cache/` の元スクリプト、`r6/scripts/` の上記依存と NCPDya を用意し、**隔離ディレクトリをカレントにして**以下を実行する。

```powershell
& .\engine\tools\scc.exe -compile (Resolve-Path 'r6/scripts').Path -customCacheDir (Resolve-Path 'r6/cache').Path
```

| 試験 | 結果 |
|---|---|
| 依存のみ | コンパイル成功。警告・エラーなし |
| NCPDya 追加 | 4本すべてが入力ログに出現。終了コード 0、警告・エラーなし |
| 日本語の説明1件を外した隔離コピー | コンパイル成功。翻訳検査は該当キーを表示して終了コード 1。コンパイラだけでは翻訳欠落を検出できない |
| 日本語の説明を復元して再コンパイル | 終了コード 0、警告・エラーなし。出力 19,278,773 bytes。入力4本と `src/` の SHA-256 一致を確認 |

## 4. 静的検査と判明した制約

- Python 3.14.11 で `python -B tests/check_localization.py` を実行し、`OK: 4 keys, 2 language packages` を確認。英日キーが一致し、実装中のプレースホルダーは0件。
- 検査ツールに対するメモリ上の変形試験16件が期待どおり。日本語欠落、重複、空値、余分なキー、接頭辞違反、英語必須キー欠落、参照ミス、直書き、言語コード違い、基準言語違い、パッケージ欠落、不正な変数、変数の回数違い・番号違いの14件を検出。コメント内の定義と変数の並べ替えの2件は許容した。
- RCF は単一タブと単一セクションのナビゲーションを省く（`R/DVRCF_HubPopup.reds:4961–4990`）。同6629–6631行のヘッダー表示を利用するためカテゴリを `Group` にも指定した。表示位置と文字幅は実機確認が必要。
- 日本語 UI でも RCF 共通表示に英語が残る可能性がある。共通キーを上書きしていない。既存キャッシュの再利用時の翻訳更新や、登録直後と画面表示時の翻訳解決順も未確定。
- `R/DVRCF_InputBridge.reds:90–113,152–158` と `R/DVRCF_SchemaCache.reds:199–258` によると、ゲーム中は Ready の20秒後にキャッシュ由来のままの登録が整理される。直後の表示だけで継続登録の合格判定をしない。

<a id="manual"></a>

## 5. ユーザーによる実機確認手順

ゲームへの配置は別途承認を得た検証環境で行う。既存環境の設定やキャッシュは削除せず、環境ごとに新しい検証用プロファイルを用意する。初回条件は `r6/storages/RedscriptConfigFramework/` に `NCPDya.json`、`NCPDya.defaults.json`、`NCPDya.cached.json` がないこと。プロファイル間で保存先が共通なら、独立した検証用コピーが必要。

1. **準備**　上記依存のみで RCF のメニュー項目を有効にし、タイトルとポーズから開けることを確認する。その後、検証用の `r6/scripts/NCPDya/` に `src/` 以下の対応する4ファイルを配置する。隔離コンパイルの出力・外部資料・検査ツールはゲームに配置しない。完全再起動後に `r6/logs/redscript_rCURRENT.log` で4本の読込とコンパイル成功を確認する。
2. **初回タイトルと翻訳**　セーブをロードする前に Configure Mods を開く。正式名が一覧に1件だけあり、見出し・項目・説明が UI 言語に一致し、初期値が OFF なら合格。項目にカーソルを合わせて説明を確認する。閉じて再度開き、重複や生のキーがないことを確認する。
3. **保存・復元**　タイトルで ON にして設定を閉じ、再表示、ニューゲーム、既存セーブのポーズメニューで ON を確認する。RCF が書き出した `NCPDya.json` の `debugLog` も照合する。プレイ中に OFF へ戻し、設定を閉じて完全再起動後も OFF であることを確認する。リセット時も既定値 OFF を確認する。
4. **登録時診断**　ON を保存した状態で完全再起動する。`FTLog` を閲覧できる構成では `[NCPDya]` を探し、イベント名、`preGame`、`player`、`native`、`codeware` を記録する。タイトルで `preGame=true`、`player=false` かつ両方の訳が一致すればプレイヤー生成前の取得を確認できる。登録時点で空欄やキーが返る場合は、画面表示時の結果と分けて記録する。ログを読めない場合は生成前の取得時点を未確認とする。切替操作そのものではログは出ない。
5. **英語・日本語・未対応言語**　UI 言語を英語、日本語、未対応のドイツ語などにして、タイトルとポーズで順に確認する。見出しは Debug、デバッグ、Debug の順。正式名は共通。字幕や音声だけを変えても UI 言語が維持されることを確認する。UI 言語変更を確定して、再表示・タイトル復帰・完全再起動のどこで反映したかを記録する。
6. **欠落時の英語表示**　専用の検証コピーだけで `Japanese.reds` の `NCPDya-Settings-DebugLog-Tip` 1行を省き、再コンパイル・再起動する。日本語で説明だけが英語になることを確認する。試験後は完全版に戻し、静的検査と再コンパイルを行う。
7. **登録の寿命**　セーブ A→B→A、タイトル復帰、再ロードを行う。ロード直後とプレイを再開して30秒以上経過した時点の両方で、設定が1件、保存値が同じ、重複ログなしを確認する。ゲームを終了して、キャッシュがある次回のタイトルでも同様に確認する。

異常時は依存版、UI 言語、キャッシュの有無、画面、操作順、期待値・実測、スクリーンショット、利用できるログを記録する。タイトルで表示できなかった場合は、初回とキャッシュ生成後を分けて調べる。ゲームに一度入れば表示される場合でも初回試験は未合格とする。

Phase 1B で確認された範囲は、冒頭の実機結果に記載した。

## 6. Phase 1C の設定基盤と検証

[承認済みの設定一覧](PHASE1C_SETTINGS.md) の20項目を5タブに実装した。Bool 9件、Int32 11件。整数スライダーと setter に同じ範囲を適用し、設定の変更・復元・リセットは設定値だけを更新する。英日パッケージは各46キー。初期化・登録処理と `NCPDya` / `debugLog` の保存IDは Phase 1B と同じ。保存と復元は RCF に委ねる。

公式PNGを原本とするカードを使用する。RCFの `DVRCF_Cards.Load` と `DVRCF_DocImg.Available`、RedIMGRetriever 0.6.2 のローカル画像指定を確認した。RedIMGRetriever がない場合は RCF 標準の頭文字表示となる。カードAPI・参照資料・配置は [ASSETS.md](ASSETS.md) を参照。

| 確認 | Phase 1C の結果 |
|---|---|
| 翻訳キー検査 | 46キー・2言語で合格。設定IDの重複、翻訳キー形式の保存ID、数値ラベルの直書き、日本語ツールチップ欠落を検出する変形試験4件も合格 |
| 設定スキーマ | 20項目・5タブ、既定値、getter と setter、スライダーと setter の範囲一致、全行のツールチップ、Phase 1B と登録クラスが一致することを静的に確認 |
| 隔離コンパイル | redscript 0.5.32、任意プラグインのスクリプトあり・なしで終了コード0、警告・エラーなし。ログは `build/phase1-image-plugin/phase1c-final.log` と `build/phase1/phase1c-final.log` |
| ZIPと画像 | CRC と収録物のバイト一致を確認。ZIP直下の `r6/` にスクリプト4本、カードJSON、派生PNGの計6本。画像参照先と 1300 × 372 の寸法、公式PNGのハッシュを確認 |

テストZIPは `dist/NCPDya-Phase1C-Test.zip`。SHA-256 は `3546361c7531f6ac7d97c3bd931a73921e49889e7a22c27338b116234f058368`。

### Phase 1C 実機確認（未検証）

1. 検証用Vortexプロファイルで Phase 1A テスト版から Phase 1C に入れ替え、Phase 1B の `debugLog` がONの保存データを残して再起動する。初回登録後の画面が1件で、既存のONを読み込み、新規項目は設定一覧の既定値になることを確認する。別の新規環境では全トグルOFFを確認する。
2. タイトル・ポーズ画面で5タブと20項目を英語・日本語・未対応言語で確認する。説明、文字幅、英語フォールバック、メニュー再表示、セーブ切替やタイトル復帰時の重複登録を [Phase 1Bの手順](PHASE1B_CHECKLIST.md) に沿って確認する。
3. 各型の値を変更して閉じ、再起動して値が保存・復元されることと、RCFのリセットで既定値になることを確認する。範囲外の復元を確認する場合は独立した検証コピーを使い、ゲーム終了中に RCF の `NCPDya.json` で `murderFine` を −1、`withdrawalSeconds` を301に変更する。再起動後、画面上で0と300を確認し、試験後は既定値に戻す。
4. RCFの大型カード一覧で、RedIMGRetriever 0.6.2 がある場合は公式画像、ない場合は頭文字が出ることを別々のプロファイルで確認する。両方で設定画面を開いて操作できることを確認する。
5. 変更・復元・リセットが手配、罰金台帳、通報、セーブやエレベーターの制限などのゲーム状態を変化させないことを確認する。

この手順作成時点では実機確認前。後日報告された結果を次節に記録する。

## 7. Phase 1D 最終回帰と配布

| 検証対象 | 結果と根拠 |
|---|---|
| 翻訳キー | 静的検査合格。英日46キーが一致し、欠落・重複・未使用キー・プレースホルダー不一致を検査。英語フォールバックと Provider の言語割当も照合 |
| 全設定 | 静的検査合格。承認済みの5タブ・Bool 9件・Int32 11件について、スキーマと既定値、getter / setter、ツールチップを照合。整数11件のUI範囲・刻み1と setter の `Clamp` の境界を確認 |
| 後方互換性 | 登録クラスは Phase 1B と一致。登録ID `NCPDya` と Bool の `debugLog` を保持。RCFの `CaptureDefaultsIn` / `RestoreFrom` で未登録の既定項目を補い、既存項目の保存値を復元する処理を照合。ユーザーが Phase 1B の `debugLog=ON` を保持して Phase 1C に更新し、ON のままになることを実機確認 |
| 隔離コンパイル | redscript 0.5.32 で任意依存のスクリプトあり・なしとも終了コード0、警告・エラーなし。ログは `build/phase1-image-plugin/phase1d-final.log` と `build/phase1/phase1d-final.log` |
| Phase 1C 実機 | ユーザーが追加設定の表示、保存・復元・リセットを確認し、正常と報告 |
| サムネイル | 公式PNGから作成済みの1300 × 372の派生画像。RCFのカード定義とローカル参照を確認。ユーザーは画像表示と頭文字表示の両方が正常と報告。追加の必須依存なし |

ユーザーから個別の結果が報告されていない、Phase 1C での全言語・全画面の再試験、保存JSONを手編集した範囲外復元、設定操作時のゲーム状態の網羅的比較は未確認。範囲検証はコンパイル済みsetterの静的照合を根拠とする。ゲーム機能に関する未確定仕様は [設定一覧](PHASE1C_SETTINGS.md#後続フェーズで決める仕様) と [Phase 2計画](PHASE2_PLAN.md) に記録した。

Vortex用の完了版は `dist/NCPDya-Phase1.zip`。実機確認済みの Phase 1C テストZIPを収録物と現行ソースの全バイトおよびCRCの一致を確認して転用した。ZIP直下の `r6/` にスクリプト4本とカード定義・派生画像の計6本を収録。SHA-256 は `3546361c7531f6ac7d97c3bd931a73921e49889e7a22c27338b116234f058368`。
