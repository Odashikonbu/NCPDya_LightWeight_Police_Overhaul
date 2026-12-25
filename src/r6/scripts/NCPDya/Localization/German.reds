module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaGerman extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Debug");
    this.Text("NCPDya-Settings-DebugLog", "Debug-Protokoll aktivieren");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Protokolliert eine Diagnosemeldung, wenn NCPDya seine Einstellungen registriert.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Bezirksbußgelder");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Erfasst Bußgelder getrennt für jeden Bezirk.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Bußgeldobergrenze pro Bezirk");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Legt den maximalen Bußgeldsaldo pro Bezirk in Eurodollar fest.");
    this.Text("NCPDya-Settings-MurderFine", "Bußgeld für Mord");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Legt das Bußgeld für das Töten eines Zivilisten in Eurodollar fest.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Bußgeld für Fahrzeugdiebstahl");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Legt das Bußgeld für Fahrzeugdiebstahl mit Fahndungsauslösung in Eurodollar fest.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Bußgeld für Polizistenmord");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Legt das Bußgeld für das Töten eines Polizisten in Eurodollar fest.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Polizeierkennung");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Erlaubt NCPD-Beamten, eine Verfolgung zu starten, wenn sie dich in einem Bezirk mit offenen Bußgeldern sehen.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Mordmeldungen durch Zivilisten");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Erlaubt zivilen Zeugen, einen Mord der Polizei zu melden.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Carjacking-Meldungen durch Zivilisten");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Erlaubt Zivilisten, die Polizei zu rufen, wenn sie aus ihrem Fahrzeug gezerrt werden.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Meldezeit");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Legt fest, wie viele Sekunden ein Zeuge zum Abschließen einer Meldung braucht.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Angriffe auf Gangmitglieder und Konzernkämpfer legalisieren");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Schließt Angriffe auf Gangmitglieder und Konzernkämpfer von den Verbrechensregeln dieser Mod aus.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Integration mit Fahrzeugdiebstahl-Mods");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Nutzt bestätigte diebstahlbezogene Fahndungsereignisse unterstützter Fahrzeugdiebstahl-Mods.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Speichern bei Fahndung erlauben");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Hebt die durch Polizeiverfolgung verursachte Speichersperre auf.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Aufzüge bei Fahndung erlauben");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Hebt die durch Polizeiverfolgung verursachte Aufzugssperre auf.");
    this.Text("NCPDya-Settings-Fines", "Bußgelder");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Verbrechen & Zeugen");
    this.Text("NCPDya-Settings-QualityOfLife", "Komfort");
    this.Text("NCPDya-Portal-Title", "NCPD-Bußgeldzahlungsportal");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "Das NCPD freut sich auf Ihre Zahlung!");
    this.Text("NCPDya-Portal-Service", "Online-Bußgeldzahlung für Bürger von Night City");
    this.Text("NCPDya-Portal-District", "Bezirk");
    this.Text("NCPDya-Portal-Balance", "Offener Betrag");
    this.Text("NCPDya-Portal-Total", "Gesamtbetrag");
    this.Text("NCPDya-Portal-Pay", "Zahlen");
    this.Text("NCPDya-Portal-PayAll", "Alle Bußgelder zahlen");
    this.Text("NCPDya-Portal-Paid", "Zahlung abgeschlossen.");
    this.Text("NCPDya-Portal-Paying", "Bußgelder werden bezahlt");
    this.Text("NCPDya-Portal-NothingDue", "Keine offenen Bußgelder.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Nicht genügend Guthaben.");
    this.Text("NCPDya-Portal-PaymentFailed", "Zahlung fehlgeschlagen. Ihre Bußgelder bleiben unverändert.");
    this.Text("NCPDya-Portal-ReviewRequired", "Zahlung konnte nicht bestätigt werden. Prüfen Sie Ihr Guthaben. Zahlungen pausiert.");
    this.Text("NCPDya-Portal-Unavailable", "Bußgeldregister nicht verfügbar. Öffnen Sie das Portal erneut.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Stadtzentrum");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Zurück");
    this.Text("NCPDya-Portal-Next", "Weiter");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
