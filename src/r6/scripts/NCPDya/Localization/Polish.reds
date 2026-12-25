module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaPolish extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Debugowanie");
    this.Text("NCPDya-Settings-DebugLog", "Włącz dziennik debugowania");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Zapisuje komunikat diagnostyczny, gdy NCPDya rejestruje swoje ustawienia.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Mandaty dzielnicowe");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Śledzi mandaty osobno dla każdej dzielnicy.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Limit mandatów na dzielnicę");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Ustawia maksymalne saldo mandatów dla każdej dzielnicy w eurodolarach.");
    this.Text("NCPDya-Settings-MurderFine", "Mandat za morderstwo");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Ustawia mandat za zabicie cywila w eurodolarach.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Mandat za kradzież pojazdu");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Ustawia mandat za kradzież pojazdu wywołującą pościg w eurodolarach.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Mandat za zabicie policjanta");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Ustawia mandat za zabicie funkcjonariusza policji w eurodolarach.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Rozpoznawanie przez policję");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Pozwala funkcjonariuszom NCPD rozpocząć pościg, gdy zauważą cię w dzielnicy z nieopłaconymi mandatami.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Zgłoszenia morderstw przez cywilów");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Pozwala cywilnym świadkom zgłaszać morderstwa na policję.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Zgłoszenia kradzieży pojazdu przez cywilów");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Pozwala cywilom wzywać policję po wyrzuceniu ich z pojazdu.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Czas zgłoszenia");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Ustawia liczbę sekund potrzebnych świadkowi na ukończenie zgłoszenia.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Legalizacja ataków na członków gangów i bojowników korporacji");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Wyłącza ataki na członków gangów i bojowników korporacji spod zasad przestępstw tego moda.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Integracja z modami na kradzież pojazdów");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Wykorzystuje potwierdzone zdarzenia pościgu za kradzież z obsługiwanych modów.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Zezwalaj na zapis podczas pościgu");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Usuwa blokadę zapisu gry spowodowaną pościgiem policji.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Zezwalaj na windy podczas pościgu");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Usuwa blokadę wind spowodowaną pościgiem policji.");
    this.Text("NCPDya-Settings-Fines", "Mandaty");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Przestępstwa i świadkowie");
    this.Text("NCPDya-Settings-QualityOfLife", "Udogodnienia");
    this.Text("NCPDya-Portal-Title", "Portal opłat mandatów NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD z niecierpliwością czeka na twoją wpłatę!");
    this.Text("NCPDya-Portal-Service", "Opłaty mandatów online dla mieszkańców Night City");
    this.Text("NCPDya-Portal-District", "Dzielnica");
    this.Text("NCPDya-Portal-Balance", "Zaległa kwota");
    this.Text("NCPDya-Portal-Total", "Łącznie do zapłaty");
    this.Text("NCPDya-Portal-Pay", "Zapłać");
    this.Text("NCPDya-Portal-PayAll", "Opłać wszystkie mandaty");
    this.Text("NCPDya-Portal-Paid", "Płatność zakończona.");
    this.Text("NCPDya-Portal-Paying", "Opłacanie mandatów");
    this.Text("NCPDya-Portal-NothingDue", "Brak zaległych mandatów.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Niewystarczające środki.");
    this.Text("NCPDya-Portal-PaymentFailed", "Płatność nie powiodła się. Mandaty pozostały bez zmian.");
    this.Text("NCPDya-Portal-ReviewRequired", "Nie udało się zweryfikować płatności. Sprawdź stan konta. Płatności wstrzymane.");
    this.Text("NCPDya-Portal-Unavailable", "Rejestr mandatów jest niedostępny. Otwórz portal ponownie.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Centrum");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacyfika");
    this.Text("NCPDya-Portal-Previous", "Wstecz");
    this.Text("NCPDya-Portal-Next", "Dalej");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
