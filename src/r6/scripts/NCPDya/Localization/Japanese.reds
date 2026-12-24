module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaJapanese extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya - Lightweight Police Overhaul");
    this.Text("NCPDya-Settings-Debug", "デバッグ");
    this.Text("NCPDya-Settings-DebugLog", "デバッグログを有効にする");
    this.Text("NCPDya-Settings-DebugLog-Tip", "NCPDya の設定を登録するときに診断情報をログに記録します。");
  }
}
