module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaArabic extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "التصحيح");
    this.Text("NCPDya-Settings-DebugLog", "تفعيل سجل التصحيح");
    this.Text("NCPDya-Settings-DebugLog-Tip", "تسجيل رسالة تشخيصية عند تسجيل NCPDya لإعداداته.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "غرامات المناطق");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "تتبّع الغرامات بشكل منفصل لكل منطقة.");
    this.Text("NCPDya-Settings-DistrictFineCap", "الحد الأقصى للغرامة لكل منطقة");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "تحديد الحد الأقصى لرصيد الغرامات في كل منطقة باليورودولار.");
    this.Text("NCPDya-Settings-MurderFine", "غرامة القتل");
    this.Text("NCPDya-Settings-MurderFine-Tip", "تحديد الغرامة مقابل قتل مدني باليورودولار.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "غرامة سرقة المركبات");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "تحديد الغرامة مقابل سرقة مركبة تؤدي إلى مطاردة الشرطة باليورودولار.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "غرامة قتل شرطي");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "تحديد الغرامة مقابل قتل ضابط شرطة باليورودولار.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "تعرّف الشرطة");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "السماح لضباط NCPD ببدء مطاردة عند رؤيتك في منطقة عليك فيها غرامات غير مدفوعة.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "بلاغات المدنيين عن القتل");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "السماح للشهود المدنيين بالإبلاغ عن جريمة قتل للشرطة.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "بلاغات المدنيين عن اختطاف المركبات");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "السماح للمدنيين بالاتصال بالشرطة عند إخراجهم بالقوة من مركباتهم.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "وقت الإبلاغ");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "تحديد عدد الثواني التي يستغرقها الشاهد لإكمال البلاغ.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "شرعنة الهجمات على أفراد العصابات ومقاتلي الشركات");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "استثناء الهجمات على أفراد العصابات ومقاتلي الشركات من قواعد الجريمة الخاصة بهذا التعديل.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "التكامل مع تعديلات سرقة المركبات");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "استخدام أحداث المطاردة المؤكدة المرتبطة بالسرقة من تعديلات سرقة المركبات المدعومة.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "السماح بالحفظ أثناء المطاردة");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "إزالة قيد الحفظ الناتج عن مطاردة الشرطة.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "السماح بالمصاعد أثناء المطاردة");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "إزالة قيد استخدام المصاعد الناتج عن مطاردة الشرطة.");
    this.Text("NCPDya-Settings-Fines", "الغرامات");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "الجرائم والشهود");
    this.Text("NCPDya-Settings-QualityOfLife", "تحسينات اللعب");
    this.Text("NCPDya-Portal-Title", "بوابة دفع غرامات NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "تتطلع NCPD إلى استلام دفعتك!");
    this.Text("NCPDya-Portal-Service", "الدفع الإلكتروني للغرامات لسكان نايت سيتي");
    this.Text("NCPDya-Portal-District", "المنطقة");
    this.Text("NCPDya-Portal-Balance", "الرصيد المستحق");
    this.Text("NCPDya-Portal-Total", "الإجمالي المستحق");
    this.Text("NCPDya-Portal-Pay", "دفع");
    this.Text("NCPDya-Portal-PayAll", "دفع جميع الغرامات");
    this.Text("NCPDya-Portal-Paid", "تم الدفع بنجاح.");
    this.Text("NCPDya-Portal-Paying", "جارٍ دفع الغرامات");
    this.Text("NCPDya-Portal-NothingDue", "لا توجد غرامات مستحقة.");
    this.Text("NCPDya-Portal-InsufficientFunds", "الرصيد غير كافٍ.");
    this.Text("NCPDya-Portal-PaymentFailed", "فشل الدفع. لم تتغير غراماتك.");
    this.Text("NCPDya-Portal-ReviewRequired", "تعذّر التحقق من الدفع. تحقّق من رصيدك. تم إيقاف المدفوعات مؤقتًا.");
    this.Text("NCPDya-Portal-Unavailable", "سجل الغرامات غير متاح. أعد فتح البوابة للمحاولة مرة أخرى.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "واتسون");
    this.Text("NCPDya-Portal-Westbrook", "ويستبروك");
    this.Text("NCPDya-Portal-CityCenter", "وسط المدينة");
    this.Text("NCPDya-Portal-Heywood", "هيوود");
    this.Text("NCPDya-Portal-SantoDomingo", "سانتو دومينغو");
    this.Text("NCPDya-Portal-Pacifica", "باسيفيكا");
    this.Text("NCPDya-Portal-Previous", "السابق");
    this.Text("NCPDya-Portal-Next", "التالي");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
