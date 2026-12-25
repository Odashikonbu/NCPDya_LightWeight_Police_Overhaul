module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaFrench extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Débogage");
    this.Text("NCPDya-Settings-DebugLog", "Activer le journal de débogage");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Enregistre un message de diagnostic lorsque NCPDya enregistre ses paramètres.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Amendes par quartier");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Suit les amendes séparément pour chaque quartier.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Plafond d'amendes par quartier");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Définit le solde maximal d'amendes pour chaque quartier, en eurodollars.");
    this.Text("NCPDya-Settings-MurderFine", "Amende pour meurtre");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Définit l'amende pour le meurtre d'un civil, en eurodollars.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Amende pour vol de véhicule");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Définit l'amende pour un vol de véhicule déclenchant un avis de recherche, en eurodollars.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Amende pour meurtre de policier");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Définit l'amende pour le meurtre d'un officier de police, en eurodollars.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Reconnaissance policière");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Permet aux agents du NCPD de lancer une poursuite lorsqu'ils vous repèrent dans un quartier où vous avez des amendes impayées.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Signalements de meurtre par les civils");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Permet aux témoins civils de signaler un meurtre à la police.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Signalements de carjacking par les civils");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Permet aux civils d'appeler la police lorsqu'ils sont expulsés de leur véhicule.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Délai de signalement");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Définit le nombre de secondes nécessaires à un témoin pour terminer un signalement.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Légaliser les attaques contre les gangs et combattants corporatistes");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Exclut les attaques contre les membres de gangs et combattants corporatistes des règles criminelles du mod.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Intégration des mods de vol de véhicule");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Utilise les événements d'avis de recherche confirmés liés au vol provenant des mods compatibles.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Autoriser la sauvegarde en étant recherché");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Supprime la restriction de sauvegarde causée par une poursuite policière.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Autoriser les ascenseurs en étant recherché");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Supprime la restriction d'ascenseur causée par une poursuite policière.");
    this.Text("NCPDya-Settings-Fines", "Amendes");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Crimes et témoins");
    this.Text("NCPDya-Settings-QualityOfLife", "Confort");
    this.Text("NCPDya-Portal-Title", "Portail de paiement des amendes du NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "Le NCPD attend votre paiement avec impatience !");
    this.Text("NCPDya-Portal-Service", "Paiement en ligne des amendes pour les résidents de Night City");
    this.Text("NCPDya-Portal-District", "Quartier");
    this.Text("NCPDya-Portal-Balance", "Solde dû");
    this.Text("NCPDya-Portal-Total", "Total dû");
    this.Text("NCPDya-Portal-Pay", "Payer");
    this.Text("NCPDya-Portal-PayAll", "Tout payer");
    this.Text("NCPDya-Portal-Paid", "Paiement effectué.");
    this.Text("NCPDya-Portal-Paying", "Paiement des amendes");
    this.Text("NCPDya-Portal-NothingDue", "Aucune amende due.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Fonds insuffisants.");
    this.Text("NCPDya-Portal-PaymentFailed", "Échec du paiement. Vos amendes n'ont pas changé.");
    this.Text("NCPDya-Portal-ReviewRequired", "Impossible de vérifier le paiement. Vérifiez vos fonds. Paiements suspendus.");
    this.Text("NCPDya-Portal-Unavailable", "Le registre des amendes est indisponible. Rouvrez le portail pour réessayer.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Centre-ville");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Préc.");
    this.Text("NCPDya-Portal-Next", "Suiv.");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
