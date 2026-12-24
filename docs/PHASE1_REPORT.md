# NCPDya - Lightweight Police Overhaul ｜ Phase 1 最小構成の検証報告

2026-12-25 ｜ Cyberpunk 2077 PC 2.51 ｜ **最小構成の実装・隔離コンパイル済み。実機未検証。Phase 1 全体は未完了**

[Phase 0 調査書の9節](RESEARCH.md#plan) を基に、今回指定された4キーと設定1項目までを実装した。ゲームへの配置・起動、既存 MOD や設定の変更、参考資料の編集は行っていない。実機試験は[後述の手順](#manual)でレビュー後に行う。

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

## 5. ユーザーによる実機確認手順（全件未実施）

ゲームへの配置は別途承認を得た検証環境で行う。既存環境の設定やキャッシュは削除せず、環境ごとに新しい検証用プロファイルを用意する。初回条件は `r6/storages/RedscriptConfigFramework/` に `NCPDya.json`、`NCPDya.defaults.json`、`NCPDya.cached.json` がないこと。プロファイル間で保存先が共通なら、独立した検証用コピーが必要。

1. **準備**　上記依存のみで RCF のメニュー項目を有効にし、タイトルとポーズから開けることを確認する。その後、検証用の `r6/scripts/NCPDya/` に `src/` 以下の対応する4ファイルを配置する。隔離コンパイルの出力・外部資料・検査ツールはゲームに配置しない。完全再起動後に `r6/logs/redscript_rCURRENT.log` で4本の読込とコンパイル成功を確認する。
2. **初回タイトルと翻訳**　セーブをロードする前に Configure Mods を開く。正式名が一覧に1件だけあり、見出し・項目・説明が UI 言語に一致し、初期値が OFF なら合格。項目にカーソルを合わせて説明を確認する。閉じて再度開き、重複や生のキーがないことを確認する。
3. **保存・復元**　タイトルで ON にして設定を閉じ、再表示、ニューゲーム、既存セーブのポーズメニューで ON を確認する。RCF が書き出した `NCPDya.json` の `debugLog` も照合する。プレイ中に OFF へ戻し、設定を閉じて完全再起動後も OFF であることを確認する。リセット時も既定値 OFF を確認する。
4. **登録時診断**　ON を保存した状態で完全再起動する。`FTLog` を閲覧できる構成では `[NCPDya]` を探し、イベント名、`preGame`、`player`、`native`、`codeware` を記録する。タイトルで `preGame=true`、`player=false` かつ両方の訳が一致すればプレイヤー生成前の取得を確認できる。登録時点で空欄やキーが返る場合は、画面表示時の結果と分けて記録する。ログを読めない場合は生成前の取得時点を未確認とする。切替操作そのものではログは出ない。
5. **英語・日本語・未対応言語**　UI 言語を英語、日本語、未対応のドイツ語などにして、タイトルとポーズで順に確認する。見出しは Debug、デバッグ、Debug の順。正式名は共通。字幕や音声だけを変えても UI 言語が維持されることを確認する。UI 言語変更を確定して、再表示・タイトル復帰・完全再起動のどこで反映したかを記録する。
6. **欠落時の英語表示**　専用の検証コピーだけで `Japanese.reds` の `NCPDya-Settings-DebugLog-Tip` 1行を省き、再コンパイル・再起動する。日本語で説明だけが英語になることを確認する。試験後は完全版に戻し、静的検査と再コンパイルを行う。
7. **登録の寿命**　セーブ A→B→A、タイトル復帰、再ロードを行う。ロード直後とプレイを再開して30秒以上経過した時点の両方で、設定が1件、保存値が同じ、重複ログなしを確認する。ゲームを終了して、キャッシュがある次回のタイトルでも同様に確認する。

異常時は依存版、UI 言語、キャッシュの有無、画面、操作順、期待値・実測、スクリーンショット、利用できるログを記録する。タイトルで表示できなかった場合は、初回とキャッシュ生成後を分けて調べる。ゲームに一度入れば表示される場合でも初回試験は未合格とする。

**レビュー待ち**　静的検査とコンパイルは合格。初回表示、プレイヤー生成前の翻訳取得、実際の保存・復元、言語切替、登録の寿命はゲームでの確認を残す。追加設定や後続フェーズには着手していない。
