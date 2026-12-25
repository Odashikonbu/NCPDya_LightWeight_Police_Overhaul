module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaTurkish extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Hata Ayıklama");
    this.Text("NCPDya-Settings-DebugLog", "Hata ayıklama günlüğünü etkinleştir");
    this.Text("NCPDya-Settings-DebugLog-Tip", "NCPDya ayarlarını kaydettiğinde bir tanılama mesajı yazar.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Bölgesel Cezalar");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Para cezalarını her bölge için ayrı ayrı takip eder.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Bölge Başına Ceza Üst Sınırı");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Her bölge için azami ceza bakiyesini eurodolar cinsinden belirler.");
    this.Text("NCPDya-Settings-MurderFine", "Cinayet Cezası");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Bir sivili öldürmenin para cezasını eurodolar cinsinden belirler.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Araç Hırsızlığı Cezası");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Aranma başlatan araç hırsızlığının para cezasını eurodolar cinsinden belirler.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Polis Öldürme Cezası");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Bir polis memurunu öldürmenin para cezasını eurodolar cinsinden belirler.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Polis Tarafından Tanınma");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Ödenmemiş cezan olan bir bölgede NCPD memurları seni gördüğünde takip başlatır.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Sivil Cinayet İhbarları");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Sivil görgü tanıklarının bir cinayeti polise ihbar etmesine izin verir.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Sivil Araç Gaspı İhbarları");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Araçlarından zorla indirilen sivillerin polisi aramasına izin verir.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "İhbar Süresi");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Bir tanığın ihbarı tamamlamak için kaç saniye harcayacağını belirler.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Çete Üyelerine ve Şirket Savaşçılarına Saldırıyı Yasal Kıl");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Çete üyelerine ve şirket savaşçılarına yapılan saldırıları modun suç kurallarından muaf tutar.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Araç Hırsızlığı Modu Entegrasyonu");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Desteklenen araç hırsızlığı modlarından gelen doğrulanmış hırsızlık kaynaklı aranma olaylarını kullanır.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Aranırken Kaydetmeye İzin Ver");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Polis takibi nedeniyle oluşan kaydetme kısıtlamasını kaldırır.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Aranırken Asansörlere İzin Ver");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Polis takibi nedeniyle oluşan asansör kısıtlamasını kaldırır.");
    this.Text("NCPDya-Settings-Fines", "Cezalar");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Suçlar ve Tanıklar");
    this.Text("NCPDya-Settings-QualityOfLife", "Oynanış Kolaylığı");
    this.Text("NCPDya-Portal-Title", "NCPD Ceza Ödeme Portalı");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD ödemenizi sabırsızlıkla bekliyor!");
    this.Text("NCPDya-Portal-Service", "Night City Sakinleri İçin Çevrimiçi Ceza Ödeme");
    this.Text("NCPDya-Portal-District", "Bölge");
    this.Text("NCPDya-Portal-Balance", "Ödenmemiş Bakiye");
    this.Text("NCPDya-Portal-Total", "Toplam Borç");
    this.Text("NCPDya-Portal-Pay", "Öde");
    this.Text("NCPDya-Portal-PayAll", "Tüm Cezaları Öde");
    this.Text("NCPDya-Portal-Paid", "Ödeme tamamlandı.");
    this.Text("NCPDya-Portal-Paying", "Cezalar ödeniyor");
    this.Text("NCPDya-Portal-NothingDue", "Ödenmesi gereken ceza yok.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Yetersiz bakiye.");
    this.Text("NCPDya-Portal-PaymentFailed", "Ödeme başarısız. Cezalarınız değişmedi.");
    this.Text("NCPDya-Portal-ReviewRequired", "Ödeme doğrulanamadı. Bakiyenizi kontrol edin. Ödemeler duraklatıldı.");
    this.Text("NCPDya-Portal-Unavailable", "Ceza defteri kullanılamıyor. Tekrar denemek için portalı yeniden açın.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Şehir Merkezi");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Önceki");
    this.Text("NCPDya-Portal-Next", "Sonraki");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
