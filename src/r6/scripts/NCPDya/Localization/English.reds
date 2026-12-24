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
    this.Text("NCPDya-Settings-MurderReportSeconds", "Reporting Time");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Set how many seconds a witness takes to complete a report.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Legalize Attacks on Gang Members and Corporate Combatants");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Exempt attacks on gang members and corporate combatants from the mod’s crime rules.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Vehicle Theft Mod Integration");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Use confirmed theft-related wanted events from supported vehicle theft mods.");
    this.Text("NCPDya-Settings-PoliceWithdrawalEnabled", "Temporary Police Withdrawal");
    this.Text("NCPDya-Settings-PoliceWithdrawalEnabled-Tip", "Allow the police to withdraw temporarily during a pursuit when officer losses reach the threshold.");
    this.Text("NCPDya-Settings-WithdrawalThreshold1", "Withdrawal Threshold at Wanted Level 1");
    this.Text("NCPDya-Settings-WithdrawalThreshold1-Tip", "Set the number of officer deaths required for withdrawal at wanted level 1.");
    this.Text("NCPDya-Settings-WithdrawalThreshold2", "Withdrawal Threshold at Wanted Level 2");
    this.Text("NCPDya-Settings-WithdrawalThreshold2-Tip", "Set the number of officer deaths required for withdrawal at wanted level 2.");
    this.Text("NCPDya-Settings-WithdrawalThreshold3", "Withdrawal Threshold at Wanted Level 3");
    this.Text("NCPDya-Settings-WithdrawalThreshold3-Tip", "Set the number of officer deaths required for withdrawal at wanted level 3.");
    this.Text("NCPDya-Settings-WithdrawalThreshold4", "Withdrawal Threshold at Wanted Level 4");
    this.Text("NCPDya-Settings-WithdrawalThreshold4-Tip", "Set the number of officer deaths required for withdrawal at wanted level 4.");
    this.Text("NCPDya-Settings-WithdrawalThreshold5", "Withdrawal Threshold at Wanted Level 5");
    this.Text("NCPDya-Settings-WithdrawalThreshold5-Tip", "Set the number of officer deaths required for withdrawal at wanted level 5.");
    this.Text("NCPDya-Settings-WithdrawalSeconds", "Withdrawal Duration");
    this.Text("NCPDya-Settings-WithdrawalSeconds-Tip", "Set how long the police withdraw, in seconds.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Allow Saving While Wanted");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Remove the saving restriction caused by police pursuit.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Allow Elevators While Wanted");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Remove the elevator restriction caused by police pursuit.");
    this.Text("NCPDya-Settings-Fines", "Fines");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Crimes and Witnesses");
    this.Text("NCPDya-Settings-PoliceWithdrawal", "Police Withdrawal");
    this.Text("NCPDya-Settings-QualityOfLife", "Quality of Life");
  }
}
