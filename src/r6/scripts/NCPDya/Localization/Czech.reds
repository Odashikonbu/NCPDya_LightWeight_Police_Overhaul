module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaCzech extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Ladění");
    this.Text("NCPDya-Settings-DebugLog", "Povolit ladicí protokol");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Zapíše diagnostickou zprávu při registraci nastavení NCPDya.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Pokuty podle čtvrtí");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Eviduje pokuty zvlášť pro každou čtvrť.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Limit pokut na čtvrť");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Nastavuje maximální zůstatek pokut pro každou čtvrť v eurodolarech.");
    this.Text("NCPDya-Settings-MurderFine", "Pokuta za vraždu");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Nastavuje pokutu za zabití civilisty v eurodolarech.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Pokuta za krádež vozidla");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Nastavuje pokutu za krádež vozidla, která vyvolá policejní pronásledování, v eurodolarech.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Pokuta za zabití policisty");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Nastavuje pokutu za zabití policisty v eurodolarech.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Rozpoznání policií");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Umožní policistům NCPD zahájit pronásledování, když tě spatří ve čtvrti s nezaplacenými pokutami.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Hlášení vražd civilisty");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Umožní civilním svědkům nahlásit vraždu policii.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Hlášení krádeže vozidla civilisty");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Umožní civilistům zavolat policii, když jsou vytaženi ze svého vozidla.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Doba hlášení");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Nastavuje, kolik sekund svědkovi trvá dokončení hlášení.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Legalizovat útoky na členy gangů a korporátní bojovníky");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Vylučuje útoky na členy gangů a korporátní bojovníky z pravidel zločinu tohoto modu.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Integrace s mody na krádeže vozidel");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Využívá potvrzené události hledanosti spojené s krádeží z podporovaných modů.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Povolit ukládání při hledanosti");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Odstraňuje omezení ukládání způsobené policejním pronásledováním.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Povolit výtahy při hledanosti");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Odstraňuje omezení výtahů způsobené policejním pronásledováním.");
    this.Text("NCPDya-Settings-Fines", "Pokuty");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Zločiny a svědci");
    this.Text("NCPDya-Settings-QualityOfLife", "Pohodlí");
    this.Text("NCPDya-Portal-Title", "Portál pro platbu pokut NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD se těší na vaši platbu!");
    this.Text("NCPDya-Portal-Service", "Online platba pokut pro obyvatele Night City");
    this.Text("NCPDya-Portal-District", "Čtvrť");
    this.Text("NCPDya-Portal-Balance", "Nezaplacený zůstatek");
    this.Text("NCPDya-Portal-Total", "Celkem k úhradě");
    this.Text("NCPDya-Portal-Pay", "Zaplatit");
    this.Text("NCPDya-Portal-PayAll", "Zaplatit všechny pokuty");
    this.Text("NCPDya-Portal-Paid", "Platba dokončena.");
    this.Text("NCPDya-Portal-Paying", "Placení pokut");
    this.Text("NCPDya-Portal-NothingDue", "Žádné nezaplacené pokuty.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Nedostatek prostředků.");
    this.Text("NCPDya-Portal-PaymentFailed", "Platba selhala. Vaše pokuty zůstaly beze změny.");
    this.Text("NCPDya-Portal-ReviewRequired", "Platbu nelze ověřit. Zkontrolujte své prostředky. Platby jsou pozastaveny.");
    this.Text("NCPDya-Portal-Unavailable", "Evidence pokut je nedostupná. Zkuste portál znovu otevřít.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Centrum města");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Zpět");
    this.Text("NCPDya-Portal-Next", "Další");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
