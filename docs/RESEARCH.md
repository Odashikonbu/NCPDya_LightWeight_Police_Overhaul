# NCPDya - Lightweight Police Overhaul — Phase 0 調査記録

2026-12-25 ｜ Cyberpunk 2077 PC 2.51 ｜ **調査レビュー待ち。Phase 1 未着手**

[仕様書](SPECIFICATION.md) の確定事項を優先し、[設計書](ARCHITECTURE.md) のフェーズ区分と試験 ID、[資料一覧](REFERENCES.md)、[開発規約](../AGENTS.md) に照らした。作業開始時に `docs/RESEARCH.md` は作業ツリーから削除され、`src/`・`tests/`・`dist/` はなかった。Git 履歴の既存調査も参照し、現物で主要経路を再確認した。地区・台帳は Phase 2 以降に扱う。外部コードの実行、ゲームへの配置、コンパイル、実機試験は行っていない。

[版・許諾](#sources) ｜ [Codeware と RCF](#localization) ｜ [台帳・地区](#core) ｜ [犯罪・目撃・再発見](#crime) ｜ [車両](#theft) ｜ [精算](#payment) ｜ [撤退](#retreat) ｜ [セーブ・リフト](#qol) ｜ [リスク](#risks) ｜ [Phase 1 計画](#plan)

## 1. 結論と証拠の範囲

**英日パッケージ一組から RCF の設定画面へ翻訳キーを渡す経路を確認した。** 表示の直前に RCF が Codeware を呼ぶ。最初の合否判定は、設定キャッシュのない初回タイトルで NCPDya が一覧に現れ、セーブを一度も読まずに正しい言語で編集できること。メニュー本体の存在、翻訳の登録、個別 MOD の登録は別々に確認する。

| 機能 | 提供資料で確認できた redscript 側の入口 | 実機または追加資料で確認する境界 |
|---|---|---|
| 設定・多言語 | 実現性が高い。英語を先に読み、UI 言語で上書き。RCF が項目を解決 | 初回タイトルの登録順、切替後のキャッシュ、RCF 自身の英語表示 |
| 地区・台帳 | 地区スタック、`ScriptableSystem` の永続フィールド | セーブ分離、境界をまたぐ犯罪、親地区・管轄 |
| 犯罪・合法化 | 死亡、攻撃者、反応分類、所属、手配入力 | 間接死、企業戦闘員の確定、他の手配を壊さない抑止 |
| 通報・再発見 | 刺激受信、視認、遅延コールバック、警察要求 | 殺人と目撃の対応、音のみ、複数頭上UI、星ゼロ時の発火 |
| 窃盗 | 専用受信処理、MOD別の送信元、条件付きコンパイル例 | 要求の同一性・受理・版の組み合わせ |
| 撤退 | 星変化、増援、MaxTac遭遇時の撤退条件 | 全星での一般警官の退避・復帰、予約済み増援 |
| 精算 | ゲーム内サイト生成、入力、所持金照会・減算 | 既存NCPDページの有無、取引完了時点・失敗復旧 |
| セーブ・リフト | 手配専用ロック、リフト権限判定 | ロード後の星、他MOD・通常認証との合成 |

独自ロジックを redscript で書ける根拠はある。依存MOD側に RED4ext 等が必要で、全構成が redscript 単体で動くという意味ではない。コア独自DLL・必須CETを追加する根拠はない。`.swift` は逆コンパイル表現。`native`・`importonly` は宣言や利用例までで、内部実装、配送順、フック可否を保証しない。行番号は提供版の1始まり。メソッドは必要に応じ修飾子を省略した。矢印は呼出しまたは要求の送受信を示し、キューをまたぐ同期性は仮定しない。

<a id="sources"></a>

### 資料索引・版・許諾

以下の略号にファイル名を連結する。すべてプロジェクト内の `references/` 基準。識別用のハッシュは表中の単一ファイルの SHA-256 先頭12桁。パッケージ版の代用にはしない。

| 略号 | 実在パス | 内容・版の根拠 |
|---|---|---|
| V | `vanilla/` | 1,788本の .swift。内側のGit HEAD `ffb0f9590ee21c89b90c7d574864be205f4325ba`、件名 `2.51`、作業差分なし。origin は `codeberg.org/flibdev/cyberpunk`。ゲーム本体との一致は未検証 |
| R | `redscript-config-framework/r6/scripts/RedscriptConfigFramework/` | 48本。`DVRCF_Registry.reds` 4828dba95b4f。履歴末尾3.4.3、`DVRCF_Api3_4_0.reds:1–4` はAPIマーカー。2.51明記 |
| B | `browser-extension/r6/scripts/BrowserExtension/` | 7本。`BrowserExtension.System.reds` a2f7ee4ea8cc。`browserController.overrides.reds:1–2` に r457 & gh057。版未確認 |
| E | `browser-extension-sample-site/r6/scripts/CustomSiteExample/` | `customSiteExample.reds` 9b691431d54a と別階層の .archive。版未確認 |
| S | `save-on-heat/r6/scripts/save-on-heat/` | `SaveOnHeat.reds` 9e72bc47e539 のみ。版未確認 |
| A | `anti-theft-measure/r6/scripts/AntiTheftMeasures/` | 35本。ソース表記 Anti-Theft Measures、モジュールは複数形。`CounterMeasure/NotifyNcpd/NotifyNcpd.reds` 61ef384bc15e。版未確認 |
| M | `midnight-acquisition/r6/scripts/MidnightAcquisition/` | 7本。履歴末尾2.3.2。`MA_Breach.reds` 83bff61982fe、`MA_Hooks.reds` 168f2d346a5d |
| G | `grand-theft-night-city/r6/scripts/GrandTheftNightCity/` | 同梱別階層込み24本。`GrandTheftNightCity.reds` b770716cab77。版未確認 |
| GM | `grand-theft-night-city/r6/scripts/MidnightAcquisition/` | `MA_Breach.reds` cdeb5c5ed30e、`MA_Hooks.reds` ea92f7c834d7。Mと配布先が重複、内容が異なる |
| W | `witness-crimes/r6/scripts/WitnessedCrime/` | 2本。`WitnessedCrime.reds` 30ddce13f478。4行と800行の表記は WitnessedCrime v3.2。仕様書の Witness Crimes に対応する提供物として調査 |
| N | `ncpd-duty-expansion/r6/scripts/NCPD Duty Expansion/` | 24本の .reds と別階層の設定資料3点。`CrimeSystem/NewDuties.reds` 96d80d06539e、`WebService/NCPDSite.reds` 9e2cebba98a7。`Config.reds:1` は `NCPDExpansion.Config`。版未確認 |
| C | `codeware/` | Git `930fd5521bfb9ba572151d17f2cfa260bc21f3c7`。`CMakeLists.txt:5` は1.22.5、`README.md:7–16` の互換欄はゲーム2.51・redscript 0.5.32以上・CET 1.39.0以上、導入要件欄はRED4ext 1.32.0以上。互換欄だけからCET必須とはしない |
| K | `codeware-wiki/` | Git `18bc22927d1ccdd6f94b6af16a22ab82d8dd74cd`、`Home.md:1` は1.21.0。Cと版が異なるため実装と併読 |
| X | `equipment-ex/` | Git `f8718ca0f09181bb203ab0dcf98ad03746652e68`。`README.md:10–17` はゲーム2.5、ArchiveXL 1.28.7以上、TweakXL 1.12.1以上、Codeware 1.21.3以上、redscript 0.5.32以上。2.51での動作は未確認。保存設計の参考、NCPDyaの依存には含めない |

- **R文書**は `redscript-config-framework/r6/storages/RedscriptConfigFramework/RedscriptConfigFramework.docs.txt`、**M文書**は `midnight-acquisition/r6/storages/RedscriptConfigFramework/MidnightAcquisition.docs.txt`。履歴の最終記載と実際の配布版は別途照合する。RとC以外の参考MODは2.51対応を保証する資料が不足。
- **N文書**は `ncpd-duty-expansion/r6/storages/RedscriptConfigFramework/NCPDDutyExpansion.docs.txt`。138–144行はRCF、154–167行は他MODとの競合報告（NCPDyaへの適用は未確認）。任意の CyberBane、NCPD Prevention Police Enhancement、併用試験用 Crowd Gangers、Night City Remember は未提供。
- Git の4資料はいずれも差分なし。HEAD を指すローカルタグは見つからなかった。RCF の追加照合値は `DVRCF_HubPopup.reds` 99890c6e6f50、`DVRCF_Pregame.reds` ca6321ae9ecd、`DVRCF_SchemaCache.reds` a46da0cc2d91、R文書 c3f79a12c89a。資料一覧の `config-framework/` と `browser-extension-example/` は実際には R と E のディレクトリ名。

### 配布元との照合

Git の origin は [V](https://codeberg.org/flibdev/cyberpunk)・[C](https://github.com/psiberx/cp2077-codeware)・[K](https://github.com/psiberx/cp2077-codeware/wiki#localization)・[X](https://github.com/psiberx/cp2077-equipment-ex)。以下は同日参照した Nexus の公開記載。検索インデックスの抜粋を含み、取得時期により版が異なる。リンクは照合先であり、手元の展開済みファイルの由来や最小対応版を保証しない。

| 資料 | 公開記載とローカル資料の関係 |
|---|---|
| [R・Redscript Configuration Framework](https://www.nexusmods.com/cyberpunk2077/mods/30726) | 3.4.3 は同梱履歴と一致。2.51 では下記の依存で試験する。API マーカーの数字だけで配布版を判定しない |
| [B・Browser Extension](https://www.nexusmods.com/cyberpunk2077/mods/10038?source_placement=requirements)・[E・Optional files](https://www.nexusmods.com/cyberpunk2077/mods/10038?tab=files) | 公開 0.9.7。redscript、RED4ext、Codeware。Mod Settings は任意。サンプルの対応版・素材許諾は要照合 |
| [W・Witnessed Crime](https://www.nexusmods.com/cyberpunk2077/mods/39916) | 公開表示 3.1.0 と提供ソースの v3.2 表記に差。redscript、Codeware、CET はログ閲覧用の任意要素。`W/Localization.reds:1–7,409` に Codeware 派生実例 |
| [N・NCPD Duty Expansion](https://www.nexusmods.com/cyberpunk2077/mods/21547?tab=description) | 公開表示に 1.11-fix1 と [1.9](https://www.nexusmods.com/cyberpunk2077/mods/21547) が混在。提供版は `DebugFunc.reds:4–6`、`WebService/NCPDSite.reds:6–11`、`PhoneService/Setup.reds:4` に RCF、Codeware、BrowserExtension、NightlyNow.Holo 参照。全依存版は未固定 |
| [S・Save On Heat](https://www.nexusmods.com/cyberpunk2077/mods/41935) | 公開 1。redscript、N は推奨扱い |
| [A・Anti-Theft Measures](https://www.nexusmods.com/cyberpunk2077/mods/27229) | 公開 2.3.3。ArchiveXL、Codeware、NightlyNow Core、RED4ext、redscript、TweakXL。AudioXL と Mod Settings は任意 |
| [M・Midnight Acquisition](https://www.nexusmods.com/cyberpunk2077/mods/28509?source_placement=requirements) | 2.3.2。M文書と整合。A 単体との連携は任意。依存の詳細は 4.2 節 |
| [G・Grand Theft Night City](https://www.nexusmods.com/cyberpunk2077/mods/27809) | 公開 1.8.1。redscript、Codeware、A、Claim Vehicles / M と依存先より後の読み込みを記載。提供 GM は M 向けの差し替えを含む。旧構成との互換は仮定しない |

- 上記 Nexus 8 本の Permissions 欄では他サイトへの再アップロード不可、改変・素材利用には事前許可が必要との表示を確認した。対象ファイルの版、追加条件、作者からの個別許諾は未確認。独自実装と依存先の別途導入を前提とする。E も独立した利用許諾を確認できない。
- **再利用条件**　V、R、B、E、S、A、M、G・GM、W、N いずれも提供ツリー内で本体の転載・改変・再配布を許可するライセンス本文を確認できず。R文書399行の MIT 表記は mod_settings、RedLib、RED4ext.SDK に関する記述。RCF全体への許可と解釈しない。著者名・クレジットも許諾の代替にしない。未提供資料は権利情報も未確認。バイナリやアーカイブ内部は未調査。
- **ライセンス本文あり**　`codeware/LICENSE`（2021 Pavel Siberx）、`equipment-ex/LICENSE`（2022 Pavel Siberx）はMIT。複製・改変・配布等を認め、複製物または実質的部分には著作権表示と許諾文の同梱が必要。再利用時は免責を含む原文を保つ。`codeware/THIRD_PARTY_LICENSES` も別途照合する。別リポジトリKに独自の許諾文は見当たらず、Cの条件を自動適用しない。
- 調査用の読み取りに限定し、独自に設計する。コード・翻訳・画像・アイコン・音声・DLL・.archive 等は取り込まず、依存は別途導入とする。配布前に各版の配布URL、Permissions、LICENSE、個別許可と必要な表記を記録する。`references/` は配布外。

以降、**P** = `V/core/systems/preventionSystem.swift`（`PreventionSystem`）、**O** = `V/orphans.swift`、**D** = `V/core/systems/prevention/districtManager.swift`、**SP** = `V/cyberpunk/puppet/scriptedPuppet.swift`、**RC** = `V/core/components/scriptComponents/reactionComponent.swift`（`ReactionManagerComponent`）。

<a id="localization"></a>

## 2. 設定・多言語対応（Phase 1）と台帳・地区（Phase 2）

### 2.1 Codeware による翻訳の定義と登録

以下の `L/` は `C/scripts/Localization/`。Codeware の `Codeware.Localization` にある2基底クラスと、RCF の `RedscriptConfigFramework.DVRCF_Provider` は別の役割を持つ。

| 順序・用途 | 確認した定義と動作 |
|---|---|
| 言語別の供給 | `L/Module/ModLocalizationProvider.reds:19–51` の `ModLocalizationProvider extends ScriptableSystem`。`GetPackage(language: CName) -> ref<ModLocalizationPackage>` と `GetFallback() -> CName` を派生先で定義。`K/Home.md:861–918` の未対応言語は null。`C/src/Red/Shared/Localization.hpp:13,19,114` と `R/translations/Provider.reds:7–34` が **英語 en-us、日本語 jp-jp** で一致。NCPDya は未対応なら null、基準は en-us とする案 |
| 文字列の定義 | `L/Module/ModLocalizationPackage.reds:26–86` の `GetEntries(type: EntryType)` が Interface の初回にマップを生成して `protected func DefineTexts()` を呼ぶ。`Text(key: String, value: String)` で登録。性別別の3引数版もある。`L/Data/LocalizationEntry.reds:18–20` は TDBID 由来のキーで照合。同一キーの二重定義はビルド前に検出する |
| ゲーム標準の文字列 | `C/src/App/Localization/LocalizationService.cpp:4–105` が同期・非同期ロードを捕捉。リソースから言語を決め、非抽象の派生型を列挙・生成 → `GetOnScreenEntries(language: CName, out nativeEntries: array<localizationPersistenceOnScreenEntry>)` → 32/64 bit のキーで追加・上書き。`L/Module/ModLocalizationProvider.reds:35–67` は基準→対象の順。セッション側の OnAttach 済みインスタンスやプレイヤーを必要としない構造。パッケージ生成を設定や台帳に依存させない |
| セッションの登録 | 同 Provider 22–25行の `OnAttach()` が `RegisterProviderRequest.Create(this)` をコンテナに送る。`L/Requests/RegisterProviderRequest.reds:7–19`、`L/LocalizationSystem.reds:36–65,238–246` で `OnRegisterProviderRequest` → `RegisterProvider(provider: ref<ModLocalizationProvider>)` → `MergeTranslations`。登録先は配列に追加するため二重に手動登録しない |
| UI 言語とキャッシュ | `L/LocalizationSystem.reds:95–118,132–196,222–232` は `/language` の `OnScreen` をインターフェース用に取得。`Subtitles` と `VoiceOver` は別。`GetInterfaceLanguage() -> CName` で照合可能。言語変更時はマップを再構築し、後着の Provider は既存の言語にマージ |
| 英語へのフォールバック | `FillTranslationData` は基準言語と異なる場合に英語を先に投入し、対象言語で同じキーを更新。パッケージが null またはキー欠落なら英語が残る。空文字の定義は欠落と同じ扱いを保証しない。両言語で未定義なら `GetText(key: String) -> String` は `GetLocalizedText` を試し、空なら入力キーを返す（198–216行）。キーが見える余地があるため英語の完全性が必須 |
| 変更通知 | `L/Watchers/LanguageSettingsWatcher.reds:14–23` は設定確定時に `UpdateLocaleRequest` を送信。`L/LocalizationSystem.reds:62–65,79–118` は `UpdateLocale` 内で `OnLocaleChange()` を通知してから `UpdateTranslations`。通知の中で新しい訳が取得できる前提を置かない。字幕・音声だけの変更も通知対象。独自監視を設けず次の表示時に解決 |

`K/Home.md:833–859` と `O:20556,24439` に `GetLocalizedText(const textKey: script_ref<String>) -> String`、`GetLocalizedTextByKey(hashKey: CName) -> String`。`X/README.md:148–153`、`X/scripts/Localization/LocalizationProvider.reds:9–45`、`X/scripts/Localization/Packages/English.reds:4–8`、`X/scripts/UI/OutfitManager.reds:98` でファイル分割からキー利用まで追える。X の対応表には日本語がないため言語コードは C と R を採用。ゲーム標準の登録と `LocalizationSystem.GetInstance(game: GameInstance) -> ref<LocalizationSystem>` の利用可能時刻が一致するかは実機で比較する。

### 2.2 Redscript Config Framework（RCF）の設定の登録、反映、保存

- **依存**　R文書358–379行。3.3.0で2.51対応の記載。提供文書の要件は redscript、Codeware、RedFunctions 0.24.0以上、Input Loader、RED4ext。Mod Settings、Native Settings UI＋CET、RedLogger、RedIMGRetriever は任意。361行によれば同梱 RedRCFInput.dll は旧版置換用の空のプレースホルダー。`bin/x64/plugins/cyber_engine_tweaks/mods/RCFNativeSettings/init.lua` は任意連携。利用側の独自ネイティブ実装は不要と見込む。
- **定義**　R文書232–329行、`R/DVRCF_Provider.reds:9–63`、`R/DVRCF_Schema.reds:61–159,342`。`RedscriptConfigFramework` の `DVRCF_Provider` 派生で `BuildSchema() -> ref<DVRCF_Schema>` を定義。`DVRCF_SchemaBuilder.New(title: String)` → `Tab` / `Section` → `Toggle(key: String, label: String)` や `Slider(key: String, label: String, minValue: Float, maxValue: Float, stepValue: Float, isInt: Bool)` → `Build()`。整数は isInt を真にし、`GetInt(key: String) -> Int32` / `SetInt(key: String, value: Int32) -> Void`、真偽値は `GetBool` / `SetBool` に対応。Float・String用の対もある。表示ラベルと固定キーを分離する。
- **登録**　`M/MA_Config.reds:14–35`、`M/MA_DVRCF.reds:6–85` に利用例。OnAttach → provider 初期化 → `DVRCF_Store.RestoreInto` で先読み → `GameInstance.GetCallbackSystem().RegisterCallback(n"Session/Ready", …)` → `OnSessionReady(event: ref<GameSessionEvent>) -> Void`。R文書302–315行はセッション準備時に一度の登録を指示。早期参照不要なら先読みを省き、登録完了まで書き込みを許可しない案。MA例の `CallbackLifetime.Forever` を無条件に踏襲せず、再ロードでの多重購読を検証する。
- **反映**　`R/DVRCF_Registry.reds:28–48,101–122` の `DVRCF.Register(gi: GameInstance, modId: String, displayName: String, description: String, provider: ref<DVRCF_Provider>) -> Void` → `RegisterMod`（同一IDは更新）→ `DVRCF_Store.Sync` → `OnSettingsRestored`（provider既定は `OnSave` 呼出し）。登録ID案は `NCPDya`。`R/DVRCF_Store.reds:7–40,118–155,244,335–387` はスキーマを再構築し得る。復元時にも setter が呼ばれるため、setterで値域を再検査し、UI構築や設定復元で台帳を変更しない。
- **保存**　`ModStorage.Open("RedscriptConfigFramework")` にMOD単位の `<modId>.json` 等。`R/DVRCF_HubPopup.reds:685–698,7641,8058` の `PersistActive` と setter、`R/DVRCF_Registry.reds:136–169` の `DVRCF.SetBool/SetInt` → `PersistFrom` を区別。プログラムからの変更は直後に保存処理を呼ぶ。残高・事件・NPC情報は入れない。
- **フック**　`R/DVRCF_Hub.reds:339–346` は `PlayerPuppet.OnGameAttached() -> Bool` の元処理後に入力を登録。`R/DVRCF_Pregame.reds:295–410` は SingleplayerMenuGameController、PauseMenuGameController、DeathMenuGameController の `PopulateMenuItemList() -> Void`、`gameuiMenuItemListGameController.AddMenuItem` の2オーバーロード、`MenuScenario_SingleplayerMenu.OnEnterScenario/OnLeaveScenario` をラップし設定メニューの挿入・表示を管理する。NCPDya 独自のメニュー項目は追加しない。

`R/DVRCF_Store.reds:118–155,251–279,354–378` では既定値を捕捉し、保存済みなら値を復元、不足キーを補い、初回なら現在値を書き出す。構造変化に応じ最大4回の同期があり得る。`R/DVRCF_HubPopup.reds:659–697,2919–2936,4919,7638–7646,8053–8067,9205` は画面離脱、取消、選択、切替、数値変更の経路。`R/DVRCF_Presets.reds:114–117` にも `OnSave()` 呼び出しがある。`R/DVRCF_Provider.reds:35–57` の `RebuildAfter(key: String) -> Bool` は再構築用。**値の変更は型別 setter で受ける。** `OnSave()` をユーザー操作一回だけの通知と扱わない。設定の復元や取消でも安全な処理にし、登録失敗時に未復元の既定値で保存を試みない。独自の変更イベント配信 API は未確認。

`R/DVRCF_Registry.reds:124–147` の `DVRCF.GetBool(gi: GameInstance, modId: String, key: String) -> Bool` と同じ引数の `GetInt` は Provider 未登録時に false / 0 を返す。この値だけでは設定を無効にしたのか登録に失敗したのか判別できない。レジストリと登録エントリを先に確認し、未準備ならバニラに委ねる。整数スライダーの操作は Float から丸めて `SetInt` に渡る（HubPopup 9199–9207行）。最大値、刻み、手入力、保存値からの復元は別々に検証する。

### 2.3 翻訳キーを渡す場所

1. `R/DVRCF_OptionsProvider.reds:21–36` は自身の設定を未解決キーで組み立てる。`R/DVRCF_Schema.reds:67–185,259–296,328–345` の `Tab(name: String)`、`Section(name: String)`、行ラベル、`Tip(text: String)`、`Dropdown(key: String, label: String, options: array<String>)` 等の表示値に `NCPDya-` キーを渡す。設定 ID・値・選択肢の順序は全言語で固定。`N/RCFProvider.reds:22–54` は構築時に解決する別例だが、解決済みの文がキャッシュに残り得る。 `R/DVRCF_HubPopup.reds:6681–6689,6809` では Toggle、Slider、Stepper、Dropdown 等がツールチップ対象で、解決済み文字列を表示する。
2. `R/DVRCF_HubPopup.reds:1253–1276,1471–1479,3176–3218` の `GoToConfig(modId: String)` → `BuildSchema()` → `CaptureSnapshot` → `LocalizeSchema(schema: ref<DVRCF_Schema>)` → `Loc(s: String) -> String` → `LocalizationSystem.GetInstance(this.m_gi).GetText(s)`。タブ名、セクション名、行の label・tooltip・caption・caption2・options 各要素を**その場で書き換える**。後二つの関数は RCF 内部の private。NCPDya が呼び出す必要はない。毎回新しいスキーマを返す。システム不在・空結果では元文字列が返る。
3. 同 1276,3146,3972行で `entry.displayName` も解決。`schema.title` や登録時の `description` に一律の解決処理は確認できない。説明は `Tip`、必要なら `Label(text: String)` にも載せる。`R/DVRCF_Cards.reds:26–48` で読む任意のカード説明は HubPopup 4111–4113行で直接 `SetText`。Phase 1 はカードを作らず、表示される登録説明があれば同一パッケージからの解決と更新時点を検証。英語検索は `R/DVRCF_SearchText.reds:21–37,80–125` で Provider を別途参照する。
4. **RCF 共通 UI の制約**。`R/translations/Japanese.reds:1,9–13,43–44,56,71` は英語からの自動補完。`English.reds` と `Japanese.reds` の単一行 `this.Text` をキーで突合すると英251件、日本語ファイル199件、同値197件、英語のみ52件。日本語ファイルに仮名・漢字を含む定義は0件。共通トグルは HubPopup 6910–6913行で `DVRCF.on/off` を使用する。日本語 UI でも共通操作が英語の可能性がある。NCPDya のカテゴリ・項目・説明・独自選択肢と切り分け、外部キーを上書きしない。

### 2.4 タイトルとゲーム内で異なる点

| 場面 | 根拠と判定 |
|---|---|
| タイトル | `R/DVRCF_Pregame.reds:266–269,295–310,382–402` はメニュー名を `GetLocalizedTextByKey` で取得。`MenuScenario_SingleplayerMenu.OnSwitchToRCFSettings` → `DVRCF_Pregame.OpenDeferred` → `RegisterProviders` → 設定に応じて即時または遅延表示。76–116,124–156行では既存連携とログを登録し、`IsPreGame()` 時に `DVRCF_SchemaCache.RegisterCached(gi)`。独自 redscript 設定 Provider をここで全列挙する処理は確認できない |
| 初回と再起動 | `R/DVRCF_SchemaCache.reds:14–78,97–196,199–230,274–315`。登録後に `<modId>.cached.json` へ保存。writer があれば初回予約は3秒後。タブ・節・ラベル・tooltip・選択肢は保存対象、caption 系は同じ再現を確認できない。タイトルでは既存エントリがなければ有効なキャッシュから `DVRCF_CachedProvider` を登録し値を復元。ファイルがない初回はこの経路だけでは表示できない |
| 言語変更 | `R/DVRCF_JsonProvider.reds:17–40,82–113,158–160` の `BuildSchema` は保持済みの同一オブジェクトを返す。キャッシュ経由で一度翻訳された表示を再度翻訳できるかは別試験。画面再表示、タイトル復帰、完全再起動を区別する |
| ゲーム内 | `R/DVRCF_Pregame.reds:312–343` のポーズメニュー → `R/DVRCF_Hub.reds:194–211 OpenLauncher()` → `DVRCF_HubPopup.ShowPicker`。`Session/Ready` で本物の設定 Provider を登録する利用例がある。`DVRCF.Register` は同 ID のキャッシュ登録を更新し `fromCache` を解除する。タイトルで編集した値を再読込できるか確認 |

**ロード後の確認時点**。提供版の `R/DVRCF_InputBridge.reds:90–113,152–158` はゲーム中の Ready から20秒後に `DVRCF_HotkeyPush.OnSweep` を予約する。`R/DVRCF_SchemaCache.reds:232–258` はキャッシュ由来のままの登録を外し、残った実登録の一覧にないキャッシュを整理する。タイトルで一覧に出ても、ゲーム内で実登録されなければ消える可能性がある。RCF 自身に管理を任せ、NCPDya に同じタイマーやファイル操作を追加しない。

**初回表示の検証案**。`K/Home.md:85–89` と `C/src/App/Callback/Controllers/GameSessionController.hpp:15–22` に `Session/Start`（スクリプトシステム初期化後）、`C/src/App/Callback/CallbackSystem.cpp:42–49,113–128` にゲーム準備・復元時の配送がある。タイトルでの発火、RCF・ストレージ・翻訳との順序は未証明。まず無キャッシュで `Session/Start` と `Session/Ready` の配送と `GameInstance.GetSystemRequestsHandler().IsPreGame()`、`DVRCF_Registry.Get(gi)`、`GetEntry(modId: String)` を観測。Ready が間に合えば R 文書の方法を優先。間に合わない場合に限りタイトルの Start 時に同じ公開登録を一度行えるかを試す。プレイ側の Ready 登録を妨げないよう、登録済み判定は現在のレジストリと Provider で行う。

Start でも早すぎる場合の調査候補は `V/cyberpunk/UI/fullscreen/pregame/preGameScenarios.swift:228–233` の `MenuScenario_SingleplayerMenu.OnEnterScenario(prevScenario: CName, userData: ref<IScriptable>) -> Bool`。R も同一箇所をラップするため、互換性とタイミングを実証できるまで採用しない。初回表示を省略する仕様変更、手書きキャッシュの配布、定期リトライは行わない。

### 2.5 通知と動的文字列

- `O:28915,55581` の `StrReplace` / `StrReplaceAll` は str・match・with が `script_ref<String>`、戻り値は String。`R/DVRCF_HubPopup.reds:1815–1817` にテンプレート解決後の `{0}`、`{1}` 置換例。地区と金額を固定番号で表し、訳ごとに順序を入れ替える案。繰り返しは `StrReplaceAll` で試し、キー単位で番号と出現数を比較する。Codeware が自動補間する前提は置かない。
- `M/MA_Breach.reds:81–95,135–137` は解決済みの String を `SimpleScreenMessage.message` に設定し `UI_Notifications.WarningMessage` に `SetVariant`。`V/cyberpunk/player/player.swift:5738–5747` の private 実例と `V/cyberpunk/UI/hud/warningMessage.swift:48–87` の `WarningMessageGameController.OnWarningMessageUpdate(value: Variant)` → `UpdateWidgets` → `inkTextRef.SetText` で照合。通知を追加する場合は既存の警告との競合を確認する。精算結果はページ内表示を優先（5節）。

<a id="core"></a>

### 2.6 セーブ単位の状態（Phase 2）

| 定義・用例 | 確認した内容 |
|---|---|
| `O:11740,17549–17551` | `GameInstance.GetScriptableSystemsContainer(self: GameInstance) -> ref<ScriptableSystemsContainer>`、`Get(systemName: CName) -> ref<ScriptableSystem>` |
| `V/core/systems/scriptableSystem.swift:2–18` | `ScriptableSystem` に `GetGameInstance() -> GameInstance`、`WasRestored() -> Bool`、`QueueRequest(request: ref<ScriptableSystemRequest>) -> Void`、`OnAttach() -> Void`、`OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void`、`OnDetach() -> Void`、`IsSavingLocked() -> Bool` |
| `P:2–45,283–329` | `private persistent let` の地区管理・各種状態と非永続の `m_heatStage` が同居。Attachで管理器を生成、Restoredでは管理器を再接続し再同期する。復元時に `SetWantedLevelFact(0)` も呼ぶ |
| `V/cyberpunk/systems/playerDevelopmentSystem.swift:2,28,2851–2863,2920` | `PlayerDevelopmentSystem` の永続配列 `m_playerData`、`PlayerDevelopmentData` の永続 `Int32`、`GetInstance` と `OnRestored` の実例 |
| `R/DVRCF_Registry.reds:21–26`、`B/BrowserExtension.System.reds:9–17`、`M/MA_Config.reds:6–21` | 前二者はモジュール込みの完全修飾名で取得、MAConfigはモジュールなし。独自派生システムの参照例。`A/Hacking/VehicleExtensions.reds:41–44` は既存車両への永続フィールド追加例であり、独自台帳の保存試験を代替しない |

**設計案**　NCPDya独自のシステムで検証済み地区ごとに固定の永続 `Int32` 残高のみを持つ。少数固定なら配列の順序変更や任意型の直列化に依存しない。キーと保存先の対応を固定し、後から名前や意味を使い回さない。セーブ前後で復元された有効残高を Attach で初期化しない。`WasRestored` だけで新規ゲームと既存セーブへの初回導入を判別できるかは不明。独自システムの登録方法・生成時期・永続フィールドの復元順は最小構成で実測する。参照取得失敗時は書き込みを止める。

#### 追加資料によるライフサイクルの照合

**Equipment-EX**　`X/scripts/OutfitSystem.reds:3–63,99,163,1124–1126` は `OutfitSystem extends ScriptableSystem` に `private persistent let m_state: ref<OutfitState>` を保持。`GetInstance(game: GameInstance) -> ref<OutfitSystem>` で `GetScriptableSystemsContainer(game).Get(NameOf<OutfitSystem>())` を使用する。`OnAttach` → `InitializeState` は未定義時だけ新規作成し、既存なら `Restore`。`OnRestored(saveVersion: Int32, gameVersion: Int32)` は参照再取得と `MigrateState`、`OnDetach` はマッピングとシステム参照を解放。`X/scripts/OutfitState.reds:131–136,354` に永続フィールドと復元処理。`X/scripts/ViewManager.reds:3–12,57–58` にも同型の取得例がある。NCPDyaはまず整数で確認し、保存オブジェクトや移行処理を先回りして増やさない。

**Codeware**　`K/Home.md:5–9,49–70` は `ScriptableService` がセッションをまたぎ、persistent な値が残ると記載。`C/src/App/Scripting/ScriptableServiceContainer.cpp:4–17,53–96` はサービス名由来の .dat を `LoadState/SaveState` で扱う。セーブ別罰金には使わない。次は `K/Home.md:85–93,150–187`、`C/src/App/Callback/CallbackSystem.hpp:15–23` と実装の照合結果。

| イベント | C側の定義・扱い |
|---|---|
| `Session/BeforeStart`、`Session/Start` | `C/src/App/Callback/CallbackSystem.cpp:42–49,125–128 OnWorldAttached/OnGamePrepared`。初期化の観測点。Ready前に台帳を書き換えない |
| `Session/Ready` | 同113–123行の `OnGameLoad/OnGameRestored` と `C/src/App/Callback/Controllers/PlayerSpawnedHook.hpp:32–40 OnPlayerSpawned`。復元フラグが偽の出現時にも `GameSessionEvent` を配送する。`GetEvents`（16–18）は別型 `EntityLifecycleEvent` を列挙しているため、実配送・RCF実例と登録時の型検査を2.51で確認。準備通知をニューゲーム専用と解釈しない |
| `Session/BeforeEnd`、`Session/End` | `C/src/App/Callback/CallbackSystem.cpp:52–99 OnBeforeWorldDetach/OnWorldDetached/OnAfterWorldDetach`。前者で有効なオブジェクトに対するUI・タイマー解除、終了時に参照・世代を無効化する候補。非継続の購読が終了時に整理される |
| `Session/BeforeSave`、`Session/AfterSave` | 同101–111行 `OnBeforeGameSave/OnAfterGameSave`。試験用の観測候補。セーブ処理に余分な同期I/Oを加えない |

`C/src/App/Callback/CallbackSystem.cpp:140–174,214` の `RegisterCallback/UnregisterCallback` と `C/scripts/Callback/CallbackLifetime.reds:1–4`、`C/scripts/Callback/CallbackSystemHandler.reds:6–9 SetLifetime` は Session / Forever を区別する。`ScriptableSystem` 内からセッション寿命で一度登録する案を優先し、イベント重複・ゲーム内再ロードでの破棄を試験する。C++のフック名を直接redscriptから呼ぶ想定は置かない。

### 2.7 地区判定（Phase 2）

1. `P:3052–3064 OnDistrictAreaEntered(request: ref<DistrictEnteredEvent>) -> Void` → `D:111–159 DistrictManager.Update(evt: ref<DistrictEnteredEvent>)` → `ManageDistrictStack`。`entered` により `PushDistrict` / `PopDistrict` を実行し、`Refresh` → `NotifySystem`。Pushで `PlayerEnteredNewDistrictEvent` に銃声・爆発の範囲を渡す。この通知を地区IDそのものと扱わない。
2. `P:403 GetCurrentDistrict() -> wref<District>` → `D:188–194` のスタック末尾。空なら null。`D:10–18` の `GetDistrictID() -> TweakDBID`、`GetDistrictRecord() -> ref<District_Record>`、`GetPresetID() -> TweakDBID` を区別。`D:160–185` の地図用表示名は保存キーにしない。
3. `O:18393–18433` の `District_Record.Type() -> gamedataDistrict`、`ParentDistrict() -> wref<District_Record>`、`ParentDistrictHandle() -> ref<District_Record>`。`D:34–77` では無線が親・祖父母をたどり、`IsDogTown()` と `IsBadlands()` が自身と直親を検査。`D:80–96 Initialize` はレコード不明時などに `PreventionData.NCPD` へフォールバックする。プリセットだけで管轄を確定しない。

| 仕様上の暫定区分 | `gamedataDistrict` の実在する列挙子（O:4839以降） |
|---|---|
| ワトソン、ウェストブルック、シティ・センター | `Watson` 4968、`Westbrook` 4971、`CityCenter` 4873 |
| ヘイウッド、サントドミンゴ、パシフィカ | `Heywood` 4911、`SantoDomingo` 4957、`Pacifica` 4950 |
| バッドランズ、ドッグタウン | `Badlands` 4852、`Dogtown` 4894 |

列挙子の存在までは確定。全サブ地区の実レコード、親子関係、DLC境界、管轄は未確定。案は自身から親へ順に辿り、循環・未定義・過深を検出して未解決で返す。除外候補の地域を先に認識し、親へ誤合算しない。現在地区はプレイヤーのスタックで、遠隔攻撃の被害地点を座標から引くAPIは未確認。事件開始時に原地区を固定し、遅延後に現在地で上書きしない。境界越しの帰属規則が決まるまで推測で記帳しない。

`C/src/App/World/DistrictResolver.hpp:5–70 GetDistrict/GetArea` と `C/src/App/Quest/QuestPhaseRegistry.cpp:276–277` はクエスト活動名の同一キーを小地区と広域に対応させる。照合用の例は Kabuki→Watson、JapanTown→Westbrook、CorpoPlaza→CityCenter、Glen→Heywood、Arroyo→SantoDomingo、Coastview→Pacifica。座標を受け取る公開APIではなく、Dogtownの対応もこの表では確認できない。Phase 2の境界試験サンプルとして使い、地名文字列による本番判定はしない。

F01 では試験上限100、地区Aの残高90からBへ移動し、原地区Aに25を要求して実加算10、B不変を確認する。上限以上なら加算せず、それ以外は上限と残高の差を先に求めて桁あふれを防ぐ。上限引下げ時の既存残高、管轄外は未決。F02 では既存セーブへの初回導入、A→B→A、タイトル経由、再起動、ニューゲームで独立性と初期値ゼロを確認する。

<a id="crime"></a>

## 3. 犯罪、目撃、警察（Phase 3–5）

### 3.1 帰属と手配の順序

| 経路 | 実在する定義と処理 |
|---|---|
| ヒット | `V/cyberpunk/damage/damageSystem.swift:1317–1351` の `DamageSystem.PostProcess(hitEvent: ref<gameHitEvent>)` は既死フラグとプレイヤー起因を検査。`SendDamageRequestToPreventionSystem` が体力比 > 0.01 で `CreateNewPreventionDamageRequest` を死亡フラグ false で送る |
| 死亡 | `V/cyberpunk/NPC/NPCPuppet.swift:3033–3049` の `NPCPuppet.OnDeath(evt: ref<gameDeathEvent>) -> Bool` が `super.OnDeath(evt)` を呼ぶ。`O:29096–29099` の `instigator: wref<GameObject>` と被害者を確認可能。`SP:2147–2149` → `V/core/entity/gameObject.swift:208–221 HandleDeathByTask/HandleDeathTask`（PostPhysicsに予約）→ `SP:282–289 HandleDeath(instigator: wref<GameObject>)` → `FindAndRewardKiller(gameKillType.Normal, instigator)` |
| 撃破・報酬 | `SP:291–301 HandleDefeated` も `FindAndRewardKiller(gameKillType.Defeat)` を呼ぶ。`V/core/entity/gameObject.swift:1231–1290,1331–1340` は候補群または instigator から報酬処理、`CheckIfPreventionShouldReact` でプレイヤーを含むと死亡フラグ true の要求を生成。`V/core/gameplay/effectors/rewardPlayerWithCrimeScoreEffector.swift:8–9 RewardPlayerWithCrimeScoreEffector.ProcessAction` にも true の呼出しあり。フラグ単独では殺人を証明できない |
| ダメージ要求 | `P:2947–3023` の `CreateNewPreventionDamageRequest(context: GameInstance, target: ref<GameObject>, attackTime: Float, attackType: gamedataAttackType, damageDealt: Float, isTargetKilled: Bool) -> Void` → `PreventionDamage` → `OnPreventionDamage(evt: ref<PreventionDamage>)` → `ShouldPreventionSystemReactToAttack` → `PreventionDamageRequest` へ変換。`P:3535–3548 CreateNewDamageRequest` → `OnDamageInput(request: ref<PreventionDamageRequest>)` は別入口。後者の通常の呼出し元は未確認 |
| 戦闘要求 | `SP:2310–2335 ScriptedPuppet.OnDamageReceived(evt: ref<gameDamageReceivedEvent>) -> Bool` はプレイヤー起因かつ `P:3025 ShouldPreventionSystemReactToDamageDealt` 成立で `CombatStartedRequestToPreventionSystem`。一方、`P:275–281 NotifyPolice(owner: ref<GameObject>)` は追跡中に状態を更新するだけで、平時の手配起動には使えない |
| スコア | `P:891–973,2045–2124` の `ProcessPreventionDamageRequest` → 入力・負値・セキュリティ領域等の検査 → `UpdateTotalCrimeScore` → `CalculateCrimeScoreForNPC/Vehicle`。閾値に達すると `StartPipeline` → `PostDamageChange` → `HeatPipeline` で次の星を要求。殺人前のヒットでも進み得る |
| 共通の星変更 | `P:1129–1146` の `CanPreventionReactToInput() -> Bool` はプレイヤー・システム有効性・ロック・シーン等を確認。`P:2141–2159 ChangeHeatStage(newHeatStage: EPreventionHeatStage, heatChangeReason: String) -> Void` は表示用Blackboard未取得で終了し、上下限を適用、同値で終了。実変更時は `UI_WantedBar.CurrentWantedLevel` 更新 → `OnHeatChanged(previousHeat: EPreventionHeatStage)`。`P:2262–2280` で敵対化、増援等。星は追跡状態の観測に使う |

**介入案**　`OnDeath` の被害者とプレイヤー帰属を基軸にし、死亡が未確認なら独自通報・課金なし。DoT、爆発、車両、仲間、環境、失神後の死亡、プレイヤーの加勢のみを区別できるか検証する。被害者ID・セッション世代・死亡の発生単位で重複を除く。上流と報酬の両方で記帳しない。`P:2982–3008` の攻撃時刻・対象ID重複検査、`IsPreventionNotified/SetIsPreventionNotified` は副作用を持つ。判定の試行目的で再呼出ししない。

### 3.2 市民・戦闘員・警官

- `SP:1350–1359,1393–1411,1552–1554` の `RefreshCachedReactionPresetData()` は反応グループから `IsCharacterCivilian()`、`IsCharacterPolice()`、`IsCharacterGanger()` の値を作る。`IsPrevention()` はこのクラスで `IsCharacterPolice()` を返す。`IsAggressive()`（1577以降）は状況依存。`IsQuest()`（3013–3015）は親判定とクエストアイテムを含む。保護対象を網羅する保証はない。
- `V/cyberpunk/items/combat_gadgets/fragGrenade.swift:1490–1504 ChooseSmartTrajectoryTarget` に `TweakDBInterface.GetCharacterRecord(puppet.GetRecordID()).Affiliation().Type()` の使用例。`O:16773,16863,29857以降` と `O:4475–4511` の `gamedataAffiliation` に `NCPD`、`Arasaka`、`Militech`、`Maelstrom`、`TygerClaws`、`Valentinos` 等が存在する。列挙子は免除リストを確定しない。
- `RC:4498–4510 IsIllegalActionAgainstGanger(stimEvent: ref<StimuliEvent>) -> Bool` は `stimInvestigateData.victimEntity` とギャング判定を使用。`P:2997–3043` は `DoNotTriggerPrevention`、`TriggerPrevention`、群衆、商人、市民、警察等を別々に扱う。
- 合法化ON時は警察・保護対象を先に除外し、所属と戦闘員属性が確定した対象だけ免除。一般企業市民・巻き添えは被害者ごとに判定。企業戦闘員を一意に示す属性の組合せは未確認。不明時はバニラ維持、独自課金なし。OFF時は免除を追加しない。暴行を殺人扱いしない。死亡時の抑止だけでは先行ヒット・別の刺激・戦闘開始からの即時手配を防げない。対象と原因を限定できない一括抑止は保留。

### 3.3 目撃と通報

1. `RC:1012–1017 OnEventReceived(stimEvent: ref<StimuliEvent>) -> Bool` → `HandleStimEventByTask` → `HandleStimEventTask` → `HandleStimEvent`（391–464）。群衆経路は `ShouldStimBeProcessedByCrowd`（2323以降、視覚時の前方・距離・高低差等）→ `HandleCrowdReaction`（2463）。他の経路は `ShouldStimBeProcessed`（1323–1371）で `IsVisual/IsAudio`、`ShouldVisualStimBeProcessed`（1168）、`ShouldAudioStimBeProcessed`（1195）等を使う。受信だけで認知を断定しない。無音かつ未視認なら通報せず、音のみの要件は未決。
2. `SP:3928–3950 HandleStimsOnHit` は近接ヒットでも `CrimeWitness` を発し得る。`V/cyberpunk/ai/Tasks/aiStimReactionTask.swift:794–799 CallPolice.Activate(context: ScriptExecutionContext) -> Void` → `P:3595–3600 CrimeWitnessRequestToPreventionSystem(context: GameInstance, criminalPosition: Vector4) -> Void` → `P:2756–2766 OnCrimeWitnessRequest(request: ref<PreventionCrimeWitnessRequest>)`。入力可能なら未追跡時に `HeatPipeline("CrimeWitness")`、追跡中は `UpdateStarState`、位置更新。`O:32621–32624` にあるのは位置だけで、目撃者・被害者・事件種別は保持されない。
3. 案は被害者と加害者に結び付いた認知情報だけを短く保持し、実死亡と照合してから通報を開始。死亡と刺激の前後順、群衆でも被害者を得られるかは要実測。`O:12141–12161 DelaySystem.DelayCallback(delayCallback: ref<DelayCallback>, timeToDelay: Float, opt isAffectedByTimeDilation: Bool) -> DelayID`、`CancelCallback(delayID: DelayID)` で満了を一度予約。通報者死亡で当人分だけ解除し、満了時に世代・生存・事件未確定を再確認。別の目撃者が成功しても同一事件の確定は一回。`V/cyberpunk/NPC/NPCPuppet.swift:425 OnDetach() -> Bool` はアンロード時の後始末候補。
4. 頭上表示候補は `V/cyberpunk/UI/widgets/healthbar/npcNamePlate.swift:2,102,183,207 NpcNameplateGameController.OnInitialize/OnUninitialize/OnScreenProjectionUpdate` と `O:18463–18487 MappinSystem.RegisterMappinWithObject(data: MappinData, object: wref<GameObject>, opt slotName: CName, opt offset: Vector3) -> NewMappinID` / `UnregisterMappin(id: NewMappinID)`。任意の複数NPCへの電話アイコン＋進捗、遮蔽、素材の利用条件は未確認。常時投影監視は追加しない。

通報完了の送信候補は上記のバニラ目撃要求。`QueueRequest` は Void で、受理や手配成立の証明にはならない。警察直接認知、警官殺害、通報OFF時、先行した即時手配との整合は未決。次のWの実例を基に実機トレースで選択的な介入位置を確定する。

#### WitnessedCrime v3.2 の実処理と仕様差

この節の行番号はすべて `W/WitnessedCrime.reds`。`W/Localization.reds` はローカライズ用。Mod Settings連携は193–201行で条件付き。

| 定義行・メソッド | 動作とNCPDyaへの示唆 |
|---|---|
| 796–853 `PreventionSystem.OnAttach()` / `OnPreventionDamage(evt: ref<PreventionDamage>) -> Void` | 初期化後の診断。攻撃時刻が負のHack、対象外、既に手配中なら元処理へ。未手配の `IsCivilianTarget`（218–226、非警察の群衆・市民・商人）では目撃者の有無にかかわらず元処理を呼ばず終了。**目撃者収集は `isTargetKilled` 検査より前**。同フラグは845行で通報者の除去に使う。これをそのまま使うと暴行でも通報が始まる |
| 228–241,265–314 `CollectVisualWitnesses(game: GameInstance, victim: ref<ScriptedPuppet>, out witnesses: array<ref<ScriptedPuppet>>)` | プレイヤーを起点に `TargetSearchQuery`、`TargetingSet.Complete`、`TSF_NPC()`、`GetTargetParts`。最大視距離にプレイヤーと被害者の距離を加え、部位からNPCを得てIDで重複排除。プレイヤー・子供・被害者を除外するが警察も候補。NCPDyaでは直接認知を分ける |
| 375–405 `CanSee(game: GameInstance, npc: ref<ScriptedPuppet>, victimPos: Vector4) -> Bool` | 生存・距離・前方向の内積、目から被害地点への `SyncRaycastByCollisionPreset`（World Static、静的のみ）。加害者の識別・動的遮蔽は別途検証。遠距離攻撃では検索半径が拡大するため、合法性と実死亡を先に判定し、候補数・レイ数を計測する |
| 316–373 `CollectHearingWitnesses`、407–419 `IsLoudAttack(player: ref<PlayerPuppet>, attackType: gamedataAttackType) -> Bool` | 非消音の射撃、爆発、圧力波を対象に再検索し距離で追加。実際の聴覚イベントの受理は検査しない。射撃時の武器と処理時の装備差、死亡側の `Direct`、装備未取得に注意。視認なし・静音の検証に射撃時の情報が必要 |
| 205–215,453–503,678–720,785–794 `AddWitnesses` → `ScheduleTick` → `WCWitnessTickCallback.Call` → `TickWitnesses` | NPCごとに弱参照、ID、開始シミュレーション時刻、ピンを保持。生存を確認し、期限を迎えた最初の1人で `FireReport`。80–98行は20秒、更新0.5秒、最大3人。`wcCrimePos` や保留フラグは共有。複数事件を区別する独自管理が必要 |
| 505–538,563–677,763–783 `OnWitnessKilled` / `RemoveWitnessAt` / `TryNewWitnessReport` | 該当者だけ削除。全員消失時には再探索・抽選し、補充できなければ取消。補充率は冒頭コメント35%に対し `NewWitnessChance()` は0.10。`QueuePinRemoval` → `WCPinCleanupCallback.Call` → `UnregisterMappin`。再抽選やこれらの数値は本作の確定仕様に含めない |
| 432–448,722–737,883–898 `RegisterWitnessPinFor` / `SetPendingHUD` / `WantedBarGameController.UpdateWantedBar(newWantedLevel: Int32)` | `Mappins.QuestDynamicMappinDefinition` と `gamedataMappinVariant.PhoneCallVariant` を `head` に登録し壁越し表示。保留時は `UI_WantedBar.CurrentWantedLevel` を書き、元のバー更新後に不透明度と表示を変更。**個別の頭上進捗ゲージ描画は提供版で未確認**。実際の星と保留表示を混ぜず、ゲージは独自検証する |
| 539–561,856–881 `FireReport` / `ChangeHeatStage` / `OnCombatStartedRequest` / `OnCrimeWitnessRequest` | 保留と全目撃者を解放し、星なしなら `SetWantedLevel` で星1を要求。後三つのラッパーは診断後に元処理へ渡す。全手配入口を抑止する仕組みではない。`SetWantedLevel` の副作用は4.3節参照 |

バニラ側の照合先は `V/core/gameplay/targetingSearchFilter.swift:2 TSF_NPC`、`O:24656 GetTargetParts(instigator: wref<GameObject>, query: TargetSearchQuery, out parts: [TS_TargetPartInfo]) -> Bool`、`O:29645 SyncRaycastByCollisionPreset`、`V/cyberpunk/items/weapon.swift:107 IsSilenced() -> Bool`、`O:1265 PhoneCallVariant`、`V/core/components/scriptComponents/gameplayRoleComponent.swift:291–297 ActivatePhoneCallIndicator/DeactivatePhoneCallIndicator`、`V/cyberpunk/UI/widgets/wanted/wantedBar.swift:76 UpdateWantedBar`。デバイス用インジケーターをNPCに適用できる保証はない。Wの `enableLogs` は182行で真だが本作は既定OFF。

### 3.4 警官による再発見

`RC:507–524 OnSenseVisibilityEvent(evt: ref<SenseVisibilityEvent>) -> Bool` が `evt.target.IsPlayer()` と `evt.isVisible` を検査（`O:25561–25569`）。`IsPrevention` または `TriggerPrevention` から `P:3560–3582 RegisterAsViewerToPreventionSystem/UnRegisterAsViewerToPreventionSystem` に渡すが、**星ゼロならここで終了**。`P:2718 OnViewerRequest` だけでは平時の再発見を捕捉できない。

上流の視認時に、有効なNCPD所属の警官・非クエスト・未追跡・入力可能・地区解決済みを確認。再発見の経済条件は **その地区の残高 > 0 のみ**。`V/cyberpunk/ai/Tasks/aiCoreTasks.swift:301–303,343–351 AICombatTargetHelper.SetNewCombatTarget` → `P:3035 ShouldPreventionSystemReactToCombat` → `P:3584–3593 CombatStartedRequestToPreventionSystem(context: GameInstance, requester: wref<GameObject>) -> Void` → `P:2744–2754 OnCombatStartedRequest` が手配開始の候補。実際の戦闘開始と平時視認の差、要求位置、星ゼロでの視認配送と敵対化を検証する。複数警官の同時要求を抑え、再課金・固定敵対・ストリートクレド判定を行わない。

### 3.5 NCPD Duty Expansion の比較調査

N側の `@addMethod`、`@addField` はN固有。バニラAPIと混同しない。特に **残高だけによる平時視認の直接の実装例は見当たらない**。

- **警官と地区**　`N/Util.reds:449–471 NPCPuppet.GetAffiliationEnum/IsDutyExpansionPrevention` は `IsPrevention()` を先に認め、さらに地区によって NCPD・NetWatch・Barghest を含める。`GetStickyDistrict(district: wref<District>) -> StickyDistrict`（89–107）はDogtown・Badlands・残りの3分類。`GetVanillaDistrict(districtRecord: ref<District_Record>) -> gamedataDistrict`（479–519）は自身と親の小地区リストを照合。仕様上の主要8区案とNCPD限定判定には別の対応表が必要。
- **犯罪起点**　`N/CrimeSystem/NewDuties.reds:39–46 CreateCrimeInfo` が地区とプレイヤー位置を固定。`NPCPuppet.ChangeHighLevelState`（81–91）は一定期間Relaxedへの遷移をAlertedに変更。`ShouldRequestHitReaction(hitEvent: ref<gameHitEvent>) -> Bool`（259–283）は元処理後に被害量などから `ProcessAssaultCrime`。`OnDeath(evt: ref<gameDeathEvent>) -> Bool`（290–311）は元処理後に `m_myKiller`、直近Hack認知、警官・ギャング・敵判定を使い殺人を分類。暴行処理や警戒延長は採用しない。
- **目撃・遅延**　`N/CrimeSystem/ReportingSystem.reds:14–62 HasVisibleNCPD/GetVisibleNPCs` は `GetTargetParts` で重複のない活動中の市民と警官を収集。`ProcessWitnessAndSurvivor(crimeInfo: CrimeInfo, opt forceCivilianReport: Bool, opt delayDuration: Float) -> Bool`（354–399）ではプレイヤー起点の `TargetingSet.Visible`。警官からプレイヤーへの視認確定とは限らない。`UpdateWitnessList/UpdateSurvivorList` → 遅延または即時の `ProcessWitnessAndSurvivor_callback`（228–351）で非活動者を再評価 → `ProcessCrime`（147–215）。`UpdateProfile` 判定が手配入力検査より前なので、窃盗手配成立後の課金判定には流用しない。
- **手配再開**　`N/CrimeSystem/NewDuties.reds:158–201` の `PreventionSystem.HeatPipeline(heatChangeReason: String)` は地区別設定等によって元処理を省く。`ShouldPreventionSystemReactToCombat(puppet: wref<ScriptedPuppet>) -> Bool` は元判定後、警官・未追跡・未要請・保存星あり等で `resumeStickHeat` を処理し、新反応有効時は元の真を偽に変える。`N/StickyNCPD/StickyNCPD.reds:189–253,290–345` は `ChangeHeatStage`、`GetPreventionMatrixPresetForCurrentDistrict`、`execInstructionSafe` をラップして保存星を調整し、`ResumeStickyHeatLevel` は入力ガード後に星を戻す。`N/WebService/ServerUtil.reds:234–295,435–440,662–672` の `CalculateStandingFromProfile`、`OnNCPDJobDoneEvent`、`ChangeAgentsAttitude` は寄付・罰金等の評価と平時敵対を連動させる。保存星・評価値・敵対の固定はいずれも対象外。
- **車両**　`N/CrimeSystem/NewDuties.reds:322–345,403–452,462–514` は `VehicleObject.OnVehicleFinishedMounting` から速度監視・偽装処理、`OnVehicleBumpEvent` から衝突処理。`gamevehicleVehicleMountableComponent.OnActionDemolition/OnActionEngineering` は元処理前に `OnCarTheft` を呼び、強奪と窃盗を分け、乗員・周囲の警官・通報を処理。`N/CrimeSystem/StolenVehicle.reds:64–116,252–327` は `TryRaisingStolenVehicleAlarm`、`MonitorVehicle`、`PlayerPuppet.OnUnmountingEvent` で盗難フラグや保存星を管理。Gの連携対象に対応するが、NCPDyaは車両の状態や検知確率を変更しない。
- **設定・ライフサイクル**　`N/DebugFunc.reds:14–59 NCPDDutyExpansion.OnAttach/OnSessionReady` もRCF先読み後の登録例。`N/Setup.reds:13–53,121–166` は `WantedBarGameController.OnInitialize/OnUninitialize` の購読、`PreventionSystem.OnRestored` の状態復元、`VehicleObject.OnGameAttached` の参照設定。`N/StickyNCPD/StickyHeatUI.reds:39–46 UpdateWantedBar` は星ゼロで保存星を描画しWと競合し得る。`N/PhoneService/Setup.reds:6–59` は `NewHudPhoneGameController.OnInitialize/OnUninitialize` と `PreventionSystem.OnRestored/OnDetach` で電話・Factのリスナーを管理。電話機能は対象外。
- **注意**　`N/CrimeSystem/NewDuties.reds:50–69,134–150` のAIタスク・`ScriptedPuppet.OnDefeated/OnDeath`、`N/StickyNCPD/StickyNCPD.reds:162` の別の `HeatPipeline`、`N/CrimeSystem/Misc.reds:24–54` の安全地帯フックはブロックコメント内。文字列検索の一致だけで有効と数えない。

<a id="theft"></a>

## 4. 車両窃盗の原因と条件付き互換（Phase 6）

### 4.1 バニラの異なる入口

| 入口 | 呼出し順と判別限界 |
|---|---|
| 車両本体 | `V/core/gameplay/vehicles.swift:397–409,464–488 VehicleObject.OnMountingEvent(evt: ref<MountingEvent>) -> Bool` → `ReevaluateStealing(character: wref<GameObject>, slotID: CName, stealingAction: Bool) -> Bool` → `StealVehicle(thief: wref<GameObject>) -> Void`。プレイヤーかつ `occupiedByNonFriendly` なら早期に真。それ以外では既盗難・運転席外・所有済みを除き、車両レコードのNCPD所属または `TriggerPrevention` タグを検査。`CrowdIllegalAction`、4.40秒の `CrimeWitness` を発し `SetIsStolen(true)`。これは成立通知を返さない |
| コンポーネント | `V/core/components/scriptComponents/vehicleComponent.swift:3038–3048,2717–2731` の `OnVehicleForceOccupantOut/OnActionDemolition/OnActionEngineering` → `VehicleComponent.StealVehicle(opt slotID: MountingSlotId)` → 条件付き乗員向け `VehicleHijackEvent` と車両向け `StealVehicleEvent`。`V/core/gameplay/vehicles.swift:1188–1190 OnStealVehicleEvent` は `m_abandoned` を立てる。上の同名メソッドと別物 |
| 専用要求 | `O:33667–33672 PreventionVehicleStolenRequest` は `requesterPosition: Vector4` と `vehicleAffiliation: gamedataAffiliation` のみ。`P:2730–2742 OnVehicleStolenRequest(request: ref<PreventionVehicleStolenRequest>) -> Void` は `CanPreventionReactToInput()` が偽、またはNCPD車両以外なら終了。未追跡時に `HeatPipeline("PlayerStoleVehicle")`、追跡中は `UpdateStarState()`。提供 .swift 全体で型名はこの宣言と受信箇所のみ。上記乗車からの送信元・実際の配送は未確認 |
| 共通刺激 | `RC:2544,2754–2763 OnCrowdReaction` は `HijackVehicle` から `CrimeWitness` を発し得る。`V/core/components/scriptComponents/vehicleComponentPS.swift:1125–1158 SendStimsOnVehicleQuickhack` は警察車両のハックでも目撃要求を送る。`P:1752–1766 OnPreventionTickRequest` も車両から刺激を再送し得る。乗車直後の刺激・位置・時刻一致は窃盗成立の証拠として不十分 |

**フォールバック案**　外部の有効な連携がない場合は専用要求を最初に検証する。受信前後で入力許可・車両所属・当該呼出し内での手配遷移を観測し、同一事件の特定と地区固定まで可能なケースだけを採用する。要求に車両IDがなく、送信元を示す情報も不足する。一般車、刺激経由、既に手配中、同時発生の対応は未証明。独自の盗難抽選や星の差からの補完は行わない。

### 4.2 3本のフックと送信元

**Anti-Theft Measures（A）**

- `A/Hacking/VehicleHackRegistration.reds:13–90` は `VehicleComponent.OnVehicleFinishedMountingEvent(evt: ref<VehicleFinishedMountingEvent>) -> Bool` をラップ。元処理後、乗車・設定・装備抽選・プレイヤー運転席・`systemEnabled`・`CanBreach` を経てエンジン停止、ブレーキ、`HotwireEngineKillCallback` と `BreachCallback` を予約。バニラ定義は `V/core/components/scriptComponents/vehicleComponent.swift:1572`。
- `A/Hacking/Breach.reds:26,71–115,117–174,176–232` の `BreachCallback.Call` と解錠経路。`ResolveBreachFailed` から対抗措置、成功後でも設定次第で `A/Hacking/ResilientSystem.reds:17–35 ResilientSystemCallback.Call` が再度対抗措置を実行。`A/CounterMeasure/CounterMeasure.reds:21–78 CounterMeasureSystem.ActivateVehicleCountermeasures(vehicleComponentPS: ref<VehicleComponentPS>) -> Bool` の戻りは警報・タイヤ等を含む論理和。 `A/Hacking/BreachMinigame.reds:39,78–99 BreachMinigameSystem.Start/OnMinigameStateChanged` からも成功・失敗の関数に分岐する。
- `A/CounterMeasure/NotifyNcpd/NotifyNcpd.reds:10–73 NotifyNcpd(vehicleComponentPS: ref<VehicleComponentPS>) -> Bool` はモジュール関数。`A/Settings/Settings.reds:48–74,386–427` の `SettingsSystem.Get()`、`notifyNcpdEnabled`、経済区分・確率、警察システムを確認。**現在の星が設定値以上なら送信せず true**。低い時に `SetWantedLevel` を作り、プレイヤー位置指定と目標星を入れ `QueueRequest`。戻り値や警報だけで計上しない。
- ほかの `@wrapMethod` は `A/Hacking/QuickHackInterceptor.reds:9–35 VehicleComponentPS.GetQuickHackActions`（元処理後にセキュリティ条件で無効化）、`A/CounterMeasure/MagnaVolt/MagnaVolt.reds:63–68 PlayerPuppet.OnUnmountingEvent`（降車後解除）、同階層 `MagnaVoltMinimap.reds:16–27 MinimapContainerController.OnPlayerAttach/OnPlayerDetach`（表示更新の開始・停止）。手配の入口ではない。`NightlyNow.Utils` の参照、`A/Sound/Sound.reds:5–6,34–39` の AudioXL 条件分岐、設定側28–46行の Mod Settings 条件分岐を確認。手元の版と公開要件の一致は未確認。

**Midnight Acquisition（M）**

- M文書52–68行は DigitalVixen Core 4.9.9以上、RCF 3.2.1以上と各依存、TweakXLを要求。ATM・RedLoggerは任意。`M/MA_Hooks.reds:3–16` に条件付き import と無条件のAPIマーカー import が併存し、DigitalVixen Core 不要とはいえない。
- `M/MA_Hooks.reds:62–112` は `VehicleObject.OnMountingEvent/OnUnmountingEvent` の元処理後に `MAInputListener` を登録・解除し、降車で `MABreachSystem.Cancel`。`OnAction` → `MA_TryStartAcquisition(player: ref<PlayerPuppet>) -> Void`（115–180、`modON`、進行中、ロックアウト、`requireClearHeat` 等）→ `M/MA_BreachMinigame.reds:16–18,34–82 MABreachSystem.Start` → `HackingMinigame.State` のリスナー → `OnMinigameStateChanged(value: Int32) -> Bool`。`M/MA_VehicleList.reds:44–50` は `scannerDetailsGameController.ShouldDisplayTwintoneTab() -> Bool` の表示条件を補う。
- `M/MA_Breach.reds:5–79,97–139` の `MA_AcquisitionSucceeded` / `MA_AcquisitionFailed` は成功時・失敗時の別々の確率で `MA_BringTheHeat(game: GameInstance, player: ref<PlayerPuppet>, stars: Int32) -> Void` を呼ぶ。任意の `CrimeWitness` 刺激を先に送信し、警察システムがあり現在値が1〜5に制限した目標より低い場合だけ `SetWantedLevel` をキューに積む。4秒後の `MAHeatNotificationCallback.Call` は要求なしでも予約される。取得成功・失敗・通知のいずれも単独では課金不可。

**Grand Theft Night City（G・GM）**

- `G/GrandTheftNightCity.reds:1–10,29–115` は ATM の `NotificationSystem` と `ResilientSystemCallback` を無条件 import。`GrandTheftEscapeSystem.IsSystemReady(player: ref<PlayerPuppet>) -> Bool` はプレイヤー、HUD進行、設定を検査。Dark Future と `NCPDExpansion.Config` は条件付き（173–261）。後者で盗難フラグを解除するため、盗難フラグを課金元にできない。
- `GM/MA_Hooks.reds:80–112,115–180` はMと同じ乗降フックを持つ。`GM/MA_Breach.reds:5–73,76–96,134–174` の `MA_BringTheHeat` は `QueueRequest` 後にシステム・乗車車両があれば `ForceStartEscapeToClaim(vehicle: ref<VehicleObject>)` を呼ぶ。失敗側にも同じ入口がある。逃走開始前にキュー処理が完了した保証はない。成功側24–45行に既に車庫登録処理があり、63–70行のフォールバック、`G/GrandTheftNightCity.reds:282–321 GTE_ClaimCountdownCallback.Call` にも登録経路がある。コメントの「後で登録」から実行順を推測しない。
- `G/GrandTheftNightCity.reds:109–111,368–411 GTE_CheckCallback.Call` は初回5秒、以降2秒間隔で星ゼロを調べる。522–574行は `PlayerPuppet.OnUnmountingEvent(evt: ref<UnmountingEvent>) -> Bool` をラップし辞退・逃走中断を処理。ATMと同じ降車メソッド。NCPDyaはこのポーリングを追加しない。
- **配布衝突**　MとGMは同じ `r6/scripts/MidnightAcquisition/MA_Hooks.reds` と `MA_Breach.reds` を異なる内容で配布する。G側にMの設定・ミニゲーム一式はない。同名関数の二重コンパイルや上書き順による挙動差を避けるため、最終的に使われるファイルの版・ハッシュ・作者の導入指示を照合する。3本の独立した通知元とは数えない。

### 4.3 成立の判定とアダプター案

1. `M/MA_Module.reds:3` は `MidnightAcquisition`、`G/GrandTheftNightCity_Module.reds:1` は `GrandTheftNightCity`、`A/CounterMeasure/NotifyNcpd/NotifyNcpd.reds:1` は `AntiTheftMeasures.CounterMeasure.NotifyNcpd`。`B/ModSettingsConditional.reds:3–12` と `M/MA_Hooks.reds:3–16` に `@if(ModuleExists("…"))` と否定側の実例あり。外部型を含む import・定義・フックすべてを条件内に閉じる案を、対象なしでもコンパイル試験する。条件化できない場合は対象版別の独立パッチ。外部ソースは編集しない。
2. モジュール存在、互換パッチのロード、実システムの取得・設定ON、原因を識別できる能力を分ける。最後まで検証できた経路だけセッションに登録。MとGMはどちらか一経路。無効・未対応版は外部経由を使わず、独立して証明できるバニラ専用要求のみ候補とする。設定で手配無効の外部処理を再現しない。
3. `P:4200–4219 SetWantedLevel` には目標星・位置強制・灰色星・セキュリティ関連フラグがあり、送信MOD・車両・事件IDはない。`P:3259–3286 OnSetWantedLevel(evt: ref<SetWantedLevel>) -> Void` は有効化・クエスト関連状態を操作し、正の星で `ChangeHeatStage(…, "QuestEvent")` を呼ぶ。これをNCPDyaから重ねて送らない。`QuestEvent` やフラグの一致で送信元を決めない。
4. 検証案は外部処理が実際に発行した要求と受信した同一要求を関連付け、セッション・事件・車両個体・開始地区・発生元を一時保持し、受理確認後に一度だけ確定すること。外部関数のローカル変数へのアクセス、グローバル関数のラップ、native `QueueRequest` の横取り、キュー通過後の参照同一性は本資料で実証されていない。これらを前提にしない。個体と車種レコードも区別する。必要なら作者提供の送信・結果通知を求める。
5. **現状は課金連携未証明**。成功・失敗通知、同時刻の別犯罪、未送信、拒否、取消、無効化、同一事件の再通知、外部からバニラへの委任を分ける。時間窓だけで結合しない。星不変時の成立定義、解錠失敗が盗難に含まれる条件、複数MOD同時発火の扱いは要決定。実証できない時は課金を見送る。3本とも対象ロジックは .reds で、CETブリッジで解決する根拠はない。

<a id="payment"></a>

## 5. Browser Extension と精算（Phase 8）

### 登録と画面操作

- バニラは `V/cyberpunk/devices/UI/internet/browserController.swift:11,35,109,140,158,189` に `BrowserGameController.OnInitialize/OnUninitialize`、`BrowserController.TryGetWebsiteData/LoadWebPage/OnPageSpawned/UnloadCurrentWebsite`。`B/browserController.overrides.reds:97–111` はゲームコントローラー初期化・終了をラップしホーム画面の入力を登録・解除（`B/HomePagePagination.reds:8–17 CustomBrowserInputListener.OnAction`）。
- `E/customSiteExample.reds:4–33,140–158` に `BrowserExtension.DataStructures/Classes/System` の import、`@addField(BrowserGameController)` と `@wrapMethod(BrowserGameController)` の利用例。`OnInitialize() -> Bool` の元処理後に端末ごとの `BrowserEventsListener` 派生を保持して `Init(logic: ref<BrowserGameController>)` → `super.Init`。`B/BrowserExtension.Classes.reds:8–48` は端末・コントローラーを記憶し、`BrowserExtensionSystem.GetInstance(device).Register(this)` を実行。続いて独自の `m_siteData` を設定。`B/BrowserExtension.DataStructures.reds:6–10 CustomInternetSite` の項目は `address: String`、`shortName: String`、`iconAtlasPath: ResRef`、`iconTexturePart: CName`。
- `B/browserController.overrides.reds:186–215,265–304` で `OnPageSpawned(widget: ref<inkWidget>, userData: ref<IScriptable>) -> Bool` が有効なホーム時に `OnHomePageSpawned` と `WebPage.FillCustomHomePage` の独自描画を利用。`LoadWebPage(const address: script_ref<String>) -> Void`（221–260）→ `TryLoadCustomWebPage` → `B/BrowserExtension.System.reds:54–78 GetWebPage(address: String, device: wref<GameObject>) -> ref<inkCompoundWidget>`。端末が同じでアドレスが前方一致する最初のリスナーへ委譲。生成できたら旧ページを破棄し Reparent、無効・未処理なら元処理へ戻る。
- `E/customSiteExample.reds:33–136` の `ExampleSiteListener.GetWebPage(address: String) -> ref<inkCompoundWidget>` は動的パネルと `inkText` を構築。`SetInteractive(true)` → `RegisterToCallback(n"OnRelease", …)` → `OnOneClicked(evt: ref<inkPointerEvent>) -> Bool` 等 → `LoadPageByAddress(address: String)`。自前の地区一覧・残高・操作結果をページ生成と操作時だけ更新できる見込み。`OnUninitialize() -> Bool` で `Uninit` → `super.Uninit` → `Unregister`、参照解放。サンプルは元のBoolを明示返却していないため、実装時は元の戻りを保存する。再表示時の重複登録・古い入力を防ぐ。
- `B/BrowserExtension.System.reds:80–109`、`B/browserController.overrides.reds:155–162` のホーム判定は無効設定・コーポ序章・EP1終盤を考慮する。`B/ModSettingsConditional.reds:3–12` は Mod Settings の有無に対応。Bの2.51で動く依存版の組合せ、バニラのジャーナル上のURL実在確認、既存ページに安全に追記するAPIは未確認。サンプルは独立サイト。独自NCPD用アドレス案は既存ジャーナル・他サイトとの衝突を照合してから決め、既存ページを遮断しない。サンプルのアーカイブを転用しない。

**Nの実例**　`N/WebService/WebsiteLink.reds:4–10` は既存向けに `NETdir://ncity.ncpd.law`、独自に `NETdir://ncity.ncpd.main` とその `/fine` を定義。`N/WebService/NCPDSite.reds:47–87,140,190–237` は `BrowserGameController.OnInitialize` で `NCPD_RedirectionSiteListener.Init` → `BrowserExtensionSystem.BlockAddress`、`OnUninitialize` で `Uninit`。`BrowserController.LoadWebPage` でサイト離脱時に入力を解除。`B/BrowserExtension.System.reds:34–78` のブロックは一覧に作用し、URL直接遷移の全面禁止までは示さない。Nと同じ前方一致アドレスを登録すると先着リスナーに吸収され得る。既存サイトの扱いは実機とジャーナル定義で確認する。

### 翻訳と動的な残高表示

- 地区名の参照先は `O:18393–18401 District_Record.LocalizedName() -> String`。地図では `V/cyberpunk/UI/fullscreen/map/worldMap.swift:633–650 OnUpdateHoveredDistricts` が `V/cyberpunk/UI/mappins/mappinUtils.swift:6 MappinUtils.GetDistrictRecord(districtType: gamedataDistrict) -> wref<District_Record>` を使い、表示キーを `inkTextRef.SetLocalizedTextString` に渡す。Dogtown は専用キーの分岐がある。地区名を単独表示する場合と、テンプレート内に解決済み名称を挿入する場合を分け、DLC 有無で照合する。
- `V/core/ui/baseWidgets/textWidget.swift:18–26` の `inkText.SetText(displayText: String, opt textParams: ref<inkTextParams>)`、`SetLocalizedTextString(locKey: String, opt textParams: ref<inkTextParams>)`、`V/core/ui/widgetReference.swift:267–273` の参照型の対応 API を確認。`V/core/ui/textParams.swift:20–24,52–56` には名前付きの `AddLocalizedString` と `AddNumber` がある。Codeware の独自キーでのタグ構文・表示結果は未確認。まず通知と共用できる2.5節の文字列置換を検証する。

- `B/browserController.overrides.reds:481` → `V/cyberpunk/devices/UI/internet/browserController.swift:333–347 WebPage.SetSlot` は shortName を `inkTextRef.SetText` に渡し、別引数のアドレスをリンクに設定。リスナーの初期化時点でサイト短縮名を翻訳し、アドレスは一定にする。端末を開いたまま言語が変わる場合の短縮名更新は要試験。
- `N/WebService/Text.reds:9–17` と `N/WebService/NCPDSite.reds:615–698` に翻訳と金額・操作文言の描画例。`E/customSiteExample.reds:50–86` の文字列リテラルは表示 API の例に限定する。NCPDya では `GetWebPage` で最新残高と地区名を取得し、2.5節の翻訳テンプレートに値を入れ `inkText.SetText`。操作後も同じ方法で結果・残高・ボタンを更新する。動的に渡した文字列の再翻訳、改行、フォント、桁数、言語変更後の再表示を L03 で確認する。支払失敗を示す文言も英日両方で用意する。

### 資金の整合性

`O:11760,19258–19278,19328` に `GameInstance.GetTransactionSystem(self: GameInstance) -> ref<TransactionSystem>`、`GetItemQuantity(obj: ref<GameObject>, itemID: ItemID) -> Int32`、`RemoveItem(obj: ref<GameObject>, itemID: ItemID, amount: Int32) -> Bool`。`V/cyberpunk/systems/marketSystem/marketSystem.swift:133–135 MarketSystem.Money() -> ItemID` は `Items.money` を使用。`V/cyberpunk/systems/playerDevelopmentSystem.swift:1663–1671,1726–1728 PlayerDevelopmentData.RemoveAllPerks/CheckPlayerRespecCost` に同じ通貨での減算・照会例。

`N/WebService/NCPDSite.reds:482,611–694,907–910,938–949,981–1000` は `LoadFinePage` → `GetWebPage` → OnRelease → `ConfirmFinePayment(evt: ref<inkPointerEvent>)` → `TransferEddies(amount: Int32) -> Bool` → `PayFine`。通常経路では所持金を調べるが、`RemoveItem` のBoolを確認せず成功扱いにする。ハックによる別分岐もある。`N/Declar.reds:397` の永続額は単一の `NCPDProfile_fine: Int32`、`N/WebService/ServerUtil.reds:457–476,509–564 GetFine/PayFine/UpdateProfile` で操作する。NCPDyaでは引き落とし結果と地区別台帳の両方を照合する。

精算案は多重入力をロック → 同じセッション・対象地区・残高を再取得 → 正額・合計の桁あふれ・所持金を検査 → 一度だけ減算 → 成功と実減少額、対象残高が一致する場合だけ台帳を減らす。不足・確実な失敗では台帳維持。Boolと残高反映の同期、同時入出金、減算後に台帳更新不能となる場合の復旧は未実証。不一致では自動再徴収や無条件返金をせず再照合し、未解決のまま機能を公開しない。手配中の精算可否・一括払い・精算後の星の扱いは要決定。

<a id="retreat"></a>

## 6. 警察撤退（Phase 7）

この節は中止前の調査記録。現行方針は [仕様書](SPECIFICATION.md#8-警察撤退実装中止) を参照。

- **集計**　`P:339–340 IsChasingPlayer() -> Bool`、`P:375–385 GetHeatStage() -> EPreventionHeatStage / GetStarState() -> EStarState / GetHeatStageAsInt() -> Uint32`、`OnHeatChanged` を追跡の境界に使う案。追跡中かつプレイヤー起因の対象警官の実死亡だけを一度集計する。`OnPreventionUnitDespawnedRequest`（1611）は退場と殺害を区別する証拠にならない。
- **増援**　`P:2262–2280,2290–2317` の `OnHeatChanged` → `TryStartVehicleRespawn`、`SpawnPipeline` → `TryRequestVehicleSpawnWithStrategy() -> Bool`（1455–1490）→ `SpawnPoliceVehicle`（2550）・`TrySpawnPoliceOnFootFallback`（2319）。`OnResupplyVehicleTicketsRequest`（1407）、`OnSpawnPoliceVehicleRequest`（1418）、`OnSpawnRoadblockRequest`（1423）、`OnPreventionTickRequest` → `CanRequestAVSpawn`（1752–1760,1429）、`TryGetAVSpawnPointsCallback` → `RequestAVSpawnAtPosition`（2434–2469）もある。単一入口の抑止では遅延済み・別経路を取りこぼす。
- **危険な候補**　`P:3418–3429 OnSetPoliceForcesPool(evt: ref<SetPoliceForcesPool>)` と `P:4365–4379` は車両・徒歩・ドローンのフラグを設定。`P:16–22,1025–1038` はクエスト用の永続値で、リセットは一律false。他者のロックを消し得る。`SetSpawnCodeRedReinforcement`（2656）は専用フラグのみ。`P:2188–2223` の星ゼロ時の一括取消、脅威除去、中立化も撤退には転用しない。
- **既存部隊**　`P:1987–1989 ShouldPreventionUnitsRetreat() -> Bool` はAV出現時に立つフラグ（2469、解除例1710,2219）。`V/core/systems/preventionSystemAIHelperClasses.swift:615–670` の `ShouldNPCRetreatFromMaxTacEncounter.Check(context: ScriptExecutionContext) -> AIbehaviorConditionOutcomes` は警察・戦闘・脅威位置・MaxTacタグと距離等を検査。`IsAVSpawned.Check` も同じフラグを読む。`ShouldRetreatBehaviorStop.Check` はMaxTac不在・戦闘終了・距離で停止する。全星での撤退スイッチにはできない。`SP:1385 StopPoliceBehaviour()` は反応キャッシュの更新のみ。`V/core/systems/prevention/policeAgentsRegistry.swift:536,603–612 VehicleAgent.Disengage()` は車両と乗員のデスポーン要求。
- **検証案**　追跡世代に紐付けた一度の期限と増援側の局所条件を検証し、自然解除で取消、満了時は星が残れば既存の再開経路に戻す。星を維持した通常警官の退避・復帰方法は未確認。増援停止だけでは仕様未達。代案への変更は承認前に行わない。閾値比較、星変更時の集計、MaxTac対象、撤退中の再発見・追加犯罪、ロード後の扱いは未決。

<a id="qol"></a>

## 7. 手配中のセーブとエレベーター（Phase 9）

- **セーブ**　`P:331–353 PreventionSystem.IsSavingLocked() -> Bool` は `IsChasingPlayer()` を返す。`S/SaveOnHeat.reds:1–21` の `@wrapMethod(PreventionSystem)` は元の結果を先に取得。ロックなし・プレイヤー未取得・`player.IsInCombat()` なら元の値。システム有効、非ロック、星ありでのみ false。他システムのセーブ制限を解除しない局所候補。警察戦闘と通常戦闘の併発時は解除できない可能性がある。同名ラッパーの他理由まで消さないか、同MOD併用と単独で分けて試験する。`P:45,317–329` からロード後の星維持は保証できない。
- **リフト**　`V/cyberpunk/devices/elevator/liftController.swift:230,282–287 LiftControllerPS.IsPlayerAuthorized() -> Bool` は `PreventionSystem.IsChasingPlayer(game: GameInstance)`（`P:3431`）で false、それ以外は `super.IsPlayerAuthorized()`。同ファイル607–618行の `ActionAuthorizeUser(opt isForced: Bool) -> ref<AuthorizeUser>` は手配時の拒否文言、621–661行の `GetActions` は電源・認証・階の無効状態を扱う。`P:2177–2179` は現在のリフトに `RefreshPlayerAuthorizationEvent` を送る。`V/cyberpunk/devices/elevator/elevatorFloorTerminalController.swift:178–222 ElevatorFloorTerminalControllerPS.GetActions/GetQuickHackActions` も認証を利用。
- **介入案**　内部の手配分岐だけを省いて通常の親認証と既存制限を維持する。Boolの false を一律 true にしたり、全ゲームで `IsChasingPlayer` を偽装したりしない。ラッパー内で親判定を安全に再利用できるか、拒否表示との整合、他MODの追加拒否の識別は未実証。全面置換は保留。セーブとリフトは個別に無効化可能にする。
- **Nとの競合**　`N/CrimeSystem/Misc.reds:3–7` は `enableElevatorDuringChase` 有効時に `LiftControllerPS.IsPlayerAuthorized` を手配の有無によらず true にする。通常認証を失うため踏襲しない。同62–100行は `GetSoftDeescalationBlinkingStarsDuration/StartBlinkingTimerRequest/GetSoftDeescalationGreyStarsDuration` で時間を調整し、`NCPDSpawnTweak.Config` 不在時に `StartSearchingTimerRequest` を全面置換する。108–118行の `PlayerDevelopmentData.RefreshDevelopmentSystemOnNewGameStarted` は初期クレド取得用（バニラ定義 `V/cyberpunk/systems/playerDevelopmentSystem.swift:2789`）。台帳ゼロ化の保証には使わない。

<a id="risks"></a>

## 8. 性能・寿命・競合の検証方針

| リスク | 対処案と検証 |
|---|---|
| フレーム負荷 | 死亡・視認・要求・操作から処理する。刺激は高頻度なので対象・プレイヤー帰属を早期に絞る。全NPC・車両走査、タイマーでの探索、独自Tick、全刺激のログは禁止。表示中のゲージだけ更新。I02で平常時と群衆戦の呼出し数・時間・残留数を比較 |
| 保存とロード | 台帳以外の事件、弱参照、登録、通報、撤退、入力ロックは一時状態。解除時は遅延IDの取消とUI・リスナー解放、世代の無効化。ロード、タイトル、機能OFF後の古いコールバックは無効。どの終了経路で `OnDetach` が届くかは要実測。通報・撤退のロード後の復元方針は未決 |
| 競合 | 同じ箇所のラップは元処理・戻り・副作用を維持し、原則一度だけ委譲。動作しない設定では即委譲。`private/final` や native への適用可否を他の例から一般化しない。警察系、Save on Heat、車両乗降、端末、RCFメニューの重複は別構成で試験。`@replaceMethod` 前提の設計にしない |
| 二重計上 | 事件と要求の対応を分離し、複数目撃者・委任・再送の一回性を検証。短期相関は確定・取消・期限・世代終了で破棄。`EntityID`、車種ID、星、経過時間のどれも単独で恒久的な一意キーにしない。デバッグは既定OFF、状態遷移と失敗要約のみ |

後続の回帰試験は設計書 `C01–C07`（致死・静音・合法化・別原因）、`V01–V04`（MODなし／単独／併用／未受理）、`P01–P03`（残高・星・撤退）、`F03`（取引）、`Q01–Q02`（複合制限・ロード）、`I01–I02`（互換・長時間）に対応させる。今回の調査は実機合格を意味しない。

### 補助ライブラリ・装備MODのフック範囲

- Cの `C/scripts/Player/PlayerSystem.reds:45–60 OnPreviewInitialized/SetupInventory` はプレイヤープレビューとフォトモード、`C/scripts/UI/ButtonHints/ButtonHintsManager.reds:81–89 OnInitialize` はメニュー等の操作ヒント、`C/scripts/UI/Popups/GenericMessageNotification.reds:37–83 OnInitialize/Close/OnHandlePressInput` は通知UI（Closeは置換）。台帳操作にこれらのUIフックを使わない。
- Xは装備・外見UI中心。`X/scripts/Overrides/EquipmentSystem.reds:9–67 EquipmentSystemPlayerData.OnAttach/OnRestored` で独自システムを再取得し、同70–107行にはワードローブ処理の置換もある。`X/scripts/Overrides/WardrobeUIGameController.reds:9–47 OnInitialize/OnUninitialize/OnBack/CloseWardrobe` は衣装画面の表示と終了を変更。`X/scripts/Overrides/PhotoModePlayerEntityComponent.reds:17–19 SetupInventory` はCと同じラップ先。Xの `scripts/` に警察・手配バー・リフト・ブラウザへの直接フックは検索範囲で見当たらない。装備UIの全挙動や併用可否は未検証。

### 補足資料の依頼と再調査方法

- **Phase 1 の検証前**　PC 2.51 のビルドと導入予定の redscript、RED4ext、Codeware、RCF、RedFunctions、Input Loader の正確な版・元アーカイブ名、可能なら現構成のコンパイルログを確認したい。提供ソースから実際のバイナリの一致は判定できない。検証用の隔離環境が必要。コード着手の承認とゲームへの配置許可は分ける。
- **Phase 2 以降**　全地区の `District_Record`・親・警察プリセットの対応、可能なら境界での実測、車両要求の送受信記録、NCPD サイトのジャーナル定義、撤退用 AI ツリーを依頼する。参考 MOD の元ファイル名・版別配布 URL、特に W の表記差、M と GM の組合せを確認したい。W に頭上ゲージの別配布がある場合はその定義と許諾も要確認。任意資料の不足で Phase 1 を止める必要はない。
- **再現**　ルートから `git -C references/vanilla log -1 --oneline` と `git -C references/vanilla status --short`、`rg --no-ignore -n 'PreventionVehicleStolenRequest|CrimeWitnessRequestToPreventionSystem|CreateNewPreventionDamageRequest' references/vanilla`、`rg --no-ignore -n -g '*.reds' '@wrapMethod|@replaceMethod|ModuleExists|SetWantedLevel|MA_BringTheHeat|NotifyNcpd' references` で定義・呼出しを再検索できる。ハッシュは `Get-FileHash -Algorithm SHA256` で対象ファイルを個別照合。外部ソースは編集しない。
- **翻訳の再照合**　`rg --no-ignore -n 'GetOnScreenEntries|FillTranslationData|OnUpdateLocaleRequest|GetTranslationFrom' references/codeware` と `rg --no-ignore -n 'RegisterCached|RegisterProviders|GoToConfig|func LocalizeSchema|func Loc\(|OnSettingsRestored' references/redscript-config-framework`。共通 UI の比較は `R/translations/` の英日ファイルの単一行 `this.Text("キー", "値")` を抽出し、キーと値をそれぞれ完全一致で比較した。

<a id="plan"></a>

## 9. Phase 1 実装計画（承認後）

**到達点は、プレイヤー生成前とプレイ中に共通の英日パッケージで設定を編集・復元できること。** ここでは翻訳と設定だけを扱う。地区・台帳、警察や車両へのフック、通知の追加、Browser Extension のサイト、装備・警察系 MOD の互換パッチは後続フェーズに置く。以下は作成案であり、実在する外部 API 名は2節に記載したものに限る。

### 9.1 小さく分けた作業順

配布ソースの起点は `src/r6/scripts/NCPDya/`。名前空間は `NCPDya` で始める。各段階でコンパイル結果と実測結果を別々に記録する。

| 順 | ファイル・作業 | 次へ進む条件 |
|---|---|---|
| 1 | PC 2.51、redscript 0.5.32+、RED4ext 1.32.0+、Codeware 1.22.5 相当、RCF 3.4.3 相当、RedFunctions 0.24.0+、対応 Input Loader で基準ログを取得。これは検証候補。正確な版を記録する | 許可された隔離環境で依存のみの起動とタイトル・ポーズ双方の RCF 表示に成功。CET、Mod Settings、Browser Extension、参考ゲームプレイ MOD なしでも確認 |
| 2 | `Localization/Provider.reds`、`Localization/English.reds`、`Localization/Japanese.reds` を UTF-8 で用意。まず正式名、設定カテゴリ、デバッグ切替と説明のキーのみ。ゲーム標準の取得と Codeware の取得を比較 | コンパイルが通り、en-us / jp-jp / 未対応言語で期待値に一致。片方の経路の成功だけでは両方の登録完了としない |
| 3 | `Core/Config.reds` に設定 Provider と登録担当を用意。固定 modId `NCPDya`、診断ログ既定 OFF の Bool 一つで `BuildSchema` と保存・復元を通す。2.4節の順序を検証し、タイトルとプレイで一回ずつ有効な登録を確保 | キャッシュなし初回タイトルで一覧・編集可能。ゲーム開始後に同じ設定が復元され、ロード・タイトル復帰・画面の開閉で重複しない。初回非表示ならこの段階で原因を記録し、後続機能を追加しない |
| 4 | `Core/Config.reds` と英日両パッケージで仕様書10節の確定設定を展開。数値は合意した範囲で整数スライダーと setter の両方で検証。設定変更・リセット・復元時の読み出しを一本化 | 表示言語を変えても保存 ID・型・値が不変。設定変更のみでゲーム状態を動かさない。機能未接続の項目を動作済みと表示・配布しない |
| 5 | `tests/` に非配布のキー検査と操作手順。`docs/LOCALIZATION.md` に UTF-8、English からの追加、Provider 対応表、キーと変数の規則、再コンパイル・完全再起動、欠落診断と RCF 共通 UI の制約を記録 | 下表を実施し、依存版、手順、期待値、実測、未検証項目を記録。試験専用の欠落キー、選択肢、診断を配布用に残さない |

### 9.2 設定の範囲と未決事項

| 分類 | Phase 1 で扱う設定 | 保留 |
|---|---|---|
| 罰金 | 地区別罰金上限の整数設定。非負、範囲外は検証してから反映 | 共通上限を各地区に適用するか地区ごとに編集するか、既定値・最大値・刻み・引下げ時の扱い。殺人・窃盗・警官殺害の個別額も暫定。暴行額は設けない |
| 犯罪と目撃者 | 目撃者通報とギャング・企業戦闘員の合法化を別々に切替 | 初期値、通報時間・ゲージの個別設定、OFF 時の罰金条件 |
| 警察撤退 | 撤退の切替 | 初期値、星別人数・秒数を設定化するか、閾値比較と再開規則 |
| QoL | 手配中のセーブとエレベーターを別々に切替 | 各初期値、他の制限との合成は Phase 9 で検証 |
| デバッグ | 診断ログを切替、既定 OFF | 有効時も登録・復元・失敗の要点だけ。常時ログなし |

罰金・再発見の個別切替も仕様書では暫定。独立して停止できる設計を維持し、公開設定の追加範囲と反映時点を決める。製品の数値や既定 ON/OFF を参考 MOD から転記しない。選択肢やプレースホルダーの試験に必要な場合は非配布の試験項目を使う。

### 9.3 受入手順と判定

| ID | 再現手順 | 合格条件 |
|---|---|---|
| L01 初回 | 言語ごとに NCPDya の設定・キャッシュが存在しない別の検証プロファイルを用意。起動直後、ロード前に設定を開き、変更して閉じる。ニューゲームと既存セーブでポーズからロード直後と RCF の20秒後の整理処理を経た時点で再確認 | タイトルから一件だけ表示。正式名・カテゴリ・各項目・説明・選択肢に生キー、空欄、文字化け、欠けがない。RCF 共通文言は別記録。保存した値とゲーム内の値が一致 |
| L02 | 未対応 UI 言語と、テスト専用に日本語1キーだけを省いた構成を別々に再コンパイル・再起動。英語の基準キーも欠けた場合は静的検査で止める | 未対応は英語、日本語の欠落は当該キーだけ英語。字幕・音声だけを変更しても UI の言語が変わらない |
| L03 予備 | 地区・金額の2変数を英日で逆順にした試験表示を作る。繰り返し、0、桁数の大きな値も確認 | 変数の未置換・誤順序なし。本番の通知・頭上表示・精算ページは各機能の実装時に別途 L03 を行う |
| L04 | 英→日→英で言語変更を確定し、設定を再度開く。キャッシュ生成前の終了と生成済みの再起動、タイトル復帰、セーブ A→B→A、設定リセット・取消・再起動を比較 | 新しい表示言語と保存値が一致。古い文言が残れば反映時点を特定し、再起動が必要な条件を明記。ログ OFF で独自出力なし。ロードごとに購読や設定欄が増えない |
| L05 | 全表示キーの参照と英日定義を抽出。プレフィックス、重複・空値、英語必須キー、英日の集合、変数の番号と個数を検査。重複・欠落・変数違いの負例も投入 | 正常系だけ合格。翻訳用 JSON、独自の言語監視、未導入 MOD の参照がない。設定用 JSON には犯罪・残高を保存しない |

**停止点**　現時点で完了したのは提供資料の静的調査。Phase 1 の着手にはユーザーの調査結果確認を待つ。初回タイトルや保存・翻訳の成立を実測できない段階で Phase 1 完了とはしない。
