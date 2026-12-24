# NCPDya 公式画像

原本は次の PNG 2点。Phase 1C では既存の公式サムネイル PNG を使用することをユーザーが承認した。原本は上書き・改名せず、変換は別ファイルに出力する。ロゴや配色を変更せず、切り抜きや引き伸ばしを避ける。

| 原本 | 寸法 | 用途 |
|---|---|---|
| [ncpdya_thumbnail.png](../assets/ncpdya_thumbnail.png) | 1672 × 941 | Nexus Mods 掲載用と RCF カード用。掲載作業は未実施 |
| [ncpdya_browser_icon.png](../assets/ncpdya_browser_icon.png) | 248 × 280 | Phase 8 のゲーム内 NCPD サイト用。未変換 |

## Phase 1 の RCF カード

配布時は以下の2ファイルを src/ から相対パスを保って収録する。ゲームへの配置は未実施。

`dist/NCPDya-Phase1.zip` には、この2ファイルと設定・ローカライズの redscript 4本を収録した。RedIMGRetriever本体は任意依存として別途導入できる。

- [r6/storages/RedscriptConfigFramework/NCPDya.card.json](../src/r6/storages/RedscriptConfigFramework/NCPDya.card.json) は登録 ID と同名。image のみを指定し、説明やカテゴリの固定文言は追加しない。
- [r6/storages/RedIMGRetriever/mods/NCPDya/thumbnail.png](../src/r6/storages/RedIMGRetriever/mods/NCPDya/thumbnail.png) はローカル参照用。原本を高さ372 px に合わせて幅を四捨五入し、661 × 372 に縮小。透明な 1300 × 372 のキャンバスの (319, 0) に配置し、左右に319、320 px を残す。System.Drawing の HighQualityBicubic と PixelOffsetMode.Half で描画し、32 bit ARGB から PNG 保存した。

### 登録の根拠

参照元は references/redscript-config-framework/ 配下。r6/storages/RedscriptConfigFramework/RedscriptConfigFramework.docs.txt の94–110行がカード仕様。r6/scripts/RedscriptConfigFramework/ の DVRCF_Cards.reds で FileFor と Load が登録 ID から JSON を読み、DVRCF_HubPopup.reds の4047–4055行が image を渡す。DVRCF_DocImage.reds の DVRCF_DocImg は RedIMGRetriever がある場合に RedIMG.PrepareDocImage を使用する。

導入環境の r6/storages/RedscriptConfigFramework/RedIMGRetriever.docs.txt の48–57、93行で 0.6.2 の mod:// 形式を確認した。mod://NCPDya/thumbnail.png は上記 mods/NCPDya/ 直下を指す。外部配信や必須依存の追加はない。プラグインなしでは RCF 標準の頭文字表示。旧版での扱いは未確認。

### 検証

派生 PNG の寸法、左右端の透明度、JSON の参照先と登録 ID、原本の差分を静的に確認。RCF のカード処理では画像の読み込みを始める前に頭文字の表示を作成し、`DVRCF_DocImg.Available()` が true の場合にだけ画像リクエストを登録する。現行の redscript 4本は RedIMGRetriever のスクリプトあり・なしの両方で隔離コンパイルに成功した。

ユーザーの実機検証では、RCFカードの画像表示と頭文字表示の両方が正常だった。画面ごとの内訳や他バージョンの結果は未報告。再試験時は 0.6.2 対応環境の RCF 大型カード一覧で画像を確認し、プラグインのない環境で頭文字と設定画面への遷移を確認する。同名画像の差し替え後はゲームを再起動する。

## Phase 8 向け調査のみ

references/browser-extension-sample-site/r6/scripts/CustomSiteExample/customSiteExample.reds の ExampleSiteListener.Init（15–20行）は base/gameplay/gui/world/internet/templates/atlases/one-icon.inkatlas とパーツ名 icon を指定する。icons_atlas.inkatlas と zetatech1 はコメント例。サンプルの archive/pc/mod/CustomSiteExample.archive は未展開。

references/browser-extension/r6/scripts/BrowserExtension/ の BrowserExtension.DataStructures.reds では iconAtlasPath が ResRef、iconTexturePart が CName。browserController.overrides.reds の481行から、references/vanilla/cyberpunk/devices/UI/internet/browserController.swift の SetSlot（333–347行）で SetAtlasResource と SetTexturePart に渡る。

[REDmodding のアイコン作成ガイド](https://wiki.redmodding.org/cyberpunk-2077-modding/modding-guides/custom-icons-and-ui/custom-in-game-icons) に基づく候補は、透過を保持した派生 PNG を WolvenKit で .xbm に変換し、専用 .inkatlas のテクスチャスロットからその相対パスを参照する構成。Phase 8 でサンプルのサイズ、圧縮、ガンマ、アルファ、パーツの矩形と表示比率を確認してから、専用パスと単一の名前付きパーツを決める。サンプルのパスを上書きしない。配置候補は archive/pc/mod/ 配下の独自アーカイブ。今回はブラウザ用リソースもスクリプトも作成していない。
