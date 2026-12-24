# NCPDya の翻訳ガイド

NCPDya - Lightweight Police Overhaul の表示文は、Codeware の言語別 redscript パッケージで管理します。基準は英語です。ゲームの **UI 言語** が日本語なら日本語を表示し、対応していない言語や日本語にないキーには英語を使います。字幕・音声・OS の言語は選択に使いません。

## 編集するファイル

| ファイル | 役割 |
|---|---|
| [English.reds](../src/r6/scripts/NCPDya/Localization/English.reds) | 英語の原文と必須キー。言語コードは `en-us` |
| [Japanese.reds](../src/r6/scripts/NCPDya/Localization/Japanese.reds) | 日本語訳。言語コードは `jp-jp` |
| [Provider.reds](../src/r6/scripts/NCPDya/Localization/Provider.reds) | UI 言語とパッケージの対応表。未対応の場合は null を返し、Codeware が英語を使用 |
| [Config.reds](../src/r6/scripts/NCPDya/Core/Config.reds) | RCF に渡すキーと設定処理。翻訳だけの変更では編集不要 |

### 現在の表示範囲

| キー | 用途 | 日本語での確認点 |
|---|---|---|
| `NCPDya-Name` | 一覧・画面名 | 正式名称 NCPDya - Lightweight Police Overhaul を維持 |
| `NCPDya-Settings-Debug` | タブ・見出し | デバッグ |
| `NCPDya-Settings-DebugLog` | 設定項目 | デバッグログを有効にする |
| `NCPDya-Settings-DebugLog-Tip` | 項目の説明 | ログが出るのは設定を登録するときだと分かる文にする |

RCF はタブが1つのときタブ名を隠します。カテゴリは設定欄の見出しでも確認できます。共通の戻るボタンや ON/OFF などは RCF 側の翻訳です。NCPDya から `DVRCF.*` のキーを定義しないでください。

## 既存の翻訳を直す

1. 英語ファイルで用途を確認し、対象言語の同じキーを探します。
2. `this.Text("NCPDya-Settings-Debug", "デバッグ");` の **第2引数だけ** を変更します。UTF-8 で保存し、1行に1件の `this.Text` を書きます。値に引用符を入れる場合は `\"` を使います。
3. 技術的な識別子、言語コード、クラス名、設定 ID の `NCPDya` と保存キー `debugLog` は翻訳しません。同じキーを同一パッケージで2回定義しないでください。
4. 下記の検査を実行します。翻訳が未完成のときは空文字で埋めず、該当キーを省くと実行時の英語フォールバックを試せます。配布用の検査では省略もエラーです。

## 言語を追加する

1. Codeware の対象版で UI 言語コードを確認します。提供資料では `references/codeware/src/Red/Shared/Localization.hpp` の `LanguageCode` と onscreens の対応を参照できます。一般的なロケール名から推測しないでください。
2. `English.reds` を同じフォルダに複製します。例えばドイツ語なら `German.reds` とし、クラス名を `NCPDyaGerman` に変更します。モジュール `NCPDya.Localization` と基底クラス `ModLocalizationPackage` は維持します。
3. 全キーの第2引数を翻訳します。固有名詞は原文のままでも構いません。
4. `Provider.reds` の `GetPackage` 内、`default` より前に対応を1行追加します。ドイツ語の例は `case n"de-de": return new NCPDyaGerman();` です。ファイル追加と同時に行い、`GetFallback` の `en-us` は維持します。
5. 全言語で検査し、追加した言語と英語の両方でゲームを再起動して表示を確認します。翻訳用 JSON や独自の言語監視は不要です。

## 開発者がキーを増やすとき

- `NCPDya-` で始め、英数字のまとまりをハイフンで区切ります。表示文を変えてもキーは維持します。英語・日本語・追加言語を同じ変更で更新してください。
- RCF の表示引数には可能な限りキーを直接渡します。言語ごとに設定キーや選択肢の順序を変えないでください。キーを追加したら検査ツールの必須一覧や対象 API も確認します。
- 現在の4件に変数はありません。将来、可変値を含める場合の検査形式は `{0}`、`{1}` などです。語順に合わせて並べ替えられます。各番号の出現回数は英語にそろえます。波括弧は変数専用です。今回の設定には置換処理を実装していないため、変数を表示する機能を追加する段階で置換と実機表示を検証してください。

## 検査とゲーム内確認

プロジェクト直下から Python 3.9 以上で実行します。外部パッケージは不要です。

```powershell
python -B tests/check_localization.py
```

現構成での成功表示は `OK: 4 keys, 2 language packages`、終了コードは 0 です。別の検証用コピーを調べる場合は `--root` に `Core/` と `Localization/` が入った NCPDya フォルダを指定します。問題があれば終了コード 1 とファイル名・キーなどが表示されます。

| 表示 | 修正方法 |
|---|---|
| `missing` / `unknown` / `unused` | 英語、各翻訳、表示側のキーの大文字小文字と参照先を照合 |
| `duplicate` / `empty value` | 重複定義をまとめ、空欄を翻訳 |
| `invalid key` / `invalid display key` | 接頭辞とキーの形式、設定欄への直接の文言記入を確認 |
| `placeholder mismatch` | 番号と回数を英語に合わせる |
| `invalid mapping` / `missing package` | 言語コード、ファイルのベース名、クラス名、Provider の分岐を確認 |

この検査は現行のリテラル表記を対象にします。redscript の型、訳の意味、動的に作ったキー、実行時の登録順や画面の見切れは判定できません。

翻訳は `.reds` に含まれるため、変更後は **redscript の再コンパイルとゲームの完全再起動** が必要です。承認済みの検証環境でコンパイルログを確認し、タイトルとポーズの両方で一覧・見出し・項目名・説明を確認します。UI 言語だけを変更した場合は、設定の確定後に画面を開き直し、タイトル復帰時と完全再起動時の結果を区別します。確認手順は [Phase 1 報告書](PHASE1_REPORT.md#manual) を参照してください。
