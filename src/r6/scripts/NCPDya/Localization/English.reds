module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaEnglish extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya - Lightweight Police Overhaul");
    this.Text("NCPDya-Settings-Debug", "Debug");
    this.Text("NCPDya-Settings-DebugLog", "Enable debug logging");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Log a diagnostic message when NCPDya registers its settings.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "District Fines");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Track fines separately for each district.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Fine Cap per District");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Set the maximum fine balance for each district, in eurodollars.");
    this.Text("NCPDya-Settings-MurderFine", "Murder Fine");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Set the fine for killing a civilian, in eurodollars.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Vehicle Theft Fine");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Set the fine for vehicle theft that triggers a wanted response, in eurodollars.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Police Killing Fine");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Set the fine for killing a police officer, in eurodollars.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Police Recognition");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Let NCPD officers initiate a pursuit when they spot you in a district where you owe fines.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Civilian Murder Reports");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Allow civilian witnesses to report a murder to the police.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Civilian Carjacking Reports");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Allow civilians to call the police when they are forced out of their vehicle.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Reporting Time");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Set how many seconds a witness takes to complete a report.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Legalize Attacks on Gang Members and Corporate Combatants");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Exempt attacks on gang members and corporate combatants from the mod’s crime rules.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Vehicle Theft Mod Integration");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Use confirmed theft-related wanted events from supported vehicle theft mods.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Allow Saving While Wanted");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Remove the saving restriction caused by police pursuit.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Allow Elevators While Wanted");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Remove the elevator restriction caused by police pursuit.");
    this.Text("NCPDya-Settings-Fines", "Fines");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Crimes and Witnesses");
    this.Text("NCPDya-Settings-QualityOfLife", "Quality of Life");
    this.Text("NCPDya-Portal-Title", "NCPD Fine Payment Portal");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "The NCPD looks forward to your payment!");
    this.Text("NCPDya-Portal-Service", "Online Fine Payment for Night City Residents");
    this.Text("NCPDya-Portal-District", "District");
    this.Text("NCPDya-Portal-Balance", "Outstanding Balance");
    this.Text("NCPDya-Portal-Total", "Total Outstanding");
    this.Text("NCPDya-Portal-Pay", "Pay");
    this.Text("NCPDya-Portal-PayAll", "Pay All Fines");
    this.Text("NCPDya-Portal-Paid", "Payment complete.");
    this.Text("NCPDya-Portal-Paying", "Paying fines");
    this.Text("NCPDya-Portal-NothingDue", "No fines are due.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Insufficient funds.");
    this.Text("NCPDya-Portal-PaymentFailed", "Payment failed. Your fines are unchanged.");
    this.Text("NCPDya-Portal-ReviewRequired", "Payment could not be verified. Check your funds. Payments are paused.");
    this.Text("NCPDya-Portal-Unavailable", "The fine ledger is unavailable. Reopen the portal to try again.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "City Center");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Previous");
    this.Text("NCPDya-Portal-Next", "Next");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
