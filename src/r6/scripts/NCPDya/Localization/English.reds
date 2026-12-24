module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaEnglish extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya - Lightweight Police Overhaul");
    this.Text("NCPDya-Settings-Debug", "Debug");
    this.Text("NCPDya-Settings-DebugLog", "Enable debug logging");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Log a diagnostic message when NCPDya registers its settings.");
  }
}
