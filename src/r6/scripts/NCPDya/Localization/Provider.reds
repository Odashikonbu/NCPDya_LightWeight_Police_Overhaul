module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaLocalizationProvider extends ModLocalizationProvider {
  public func GetFallback() -> CName {
    return n"en-us";
  }

  public func GetPackage(language: CName) -> ref<ModLocalizationPackage> {
    switch language {
      case n"ar-ar": return new NCPDyaArabic();
      case n"cz-cz": return new NCPDyaCzech();
      case n"de-de": return new NCPDyaGerman();
      case n"en-us": return new NCPDyaEnglish();
      case n"es-es": return new NCPDyaSpanish();
      case n"es-mx": return new NCPDyaSpanishLatam();
      case n"fr-fr": return new NCPDyaFrench();
      case n"hu-hu": return new NCPDyaHungarian();
      case n"it-it": return new NCPDyaItalian();
      case n"jp-jp": return new NCPDyaJapanese();
      case n"kr-kr": return new NCPDyaKorean();
      case n"pl-pl": return new NCPDyaPolish();
      case n"pt-br": return new NCPDyaBrazilianPortuguese();
      case n"ru-ru": return new NCPDyaRussian();
      case n"th-th": return new NCPDyaThai();
      case n"tr-tr": return new NCPDyaTurkish();
      case n"ua-ua": return new NCPDyaUkrainian();
      case n"zh-cn": return new NCPDyaChineseSimplified();
      case n"zh-tw": return new NCPDyaChineseTraditional();
      default: return null;
    }
  }
}
