module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaLocalizationProvider extends ModLocalizationProvider {
  public func GetFallback() -> CName {
    return n"en-us";
  }

  public func GetPackage(language: CName) -> ref<ModLocalizationPackage> {
    switch language {
      case n"en-us": return new NCPDyaEnglish();
      case n"jp-jp": return new NCPDyaJapanese();
      default: return null;
    }
  }
}
