module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaItalian extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Debug");
    this.Text("NCPDya-Settings-DebugLog", "Abilita registro di debug");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Registra un messaggio diagnostico quando NCPDya registra le impostazioni.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Multe per distretto");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Registra le multe separatamente per ogni distretto.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Limite multe per distretto");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Imposta il saldo massimo delle multe per ogni distretto, in eurodollari.");
    this.Text("NCPDya-Settings-MurderFine", "Multa per omicidio");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Imposta la multa per l'uccisione di un civile, in eurodollari.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Multa per furto d'auto");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Imposta la multa per un furto di veicolo che attiva un mandato di ricerca, in eurodollari.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Multa per uccisione di un agente");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Imposta la multa per l'uccisione di un agente di polizia, in eurodollari.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Riconoscimento della polizia");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Consente agli agenti dell'NCPD di avviare un inseguimento se ti avvistano in un distretto dove hai multe da pagare.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Segnalazioni civili di omicidio");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Consente ai testimoni civili di segnalare un omicidio alla polizia.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Segnalazioni civili di furto con scasso d'auto");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Consente ai civili di chiamare la polizia quando vengono buttati fuori dal loro veicolo.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Tempo di segnalazione");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Imposta quanti secondi impiega un testimone per completare una segnalazione.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Legalizza gli attacchi a gang e combattenti corporativi");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Esenta gli attacchi a membri di gang e combattenti corporativi dalle regole sui crimini della mod.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Integrazione con mod di furto veicoli");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Usa gli eventi di ricerca confermati legati al furto provenienti dalle mod supportate.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Consenti il salvataggio se ricercato");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Rimuove la restrizione di salvataggio causata dall'inseguimento della polizia.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Consenti gli ascensori se ricercato");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Rimuove la restrizione agli ascensori causata dall'inseguimento della polizia.");
    this.Text("NCPDya-Settings-Fines", "Multe");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Crimini e testimoni");
    this.Text("NCPDya-Settings-QualityOfLife", "Qualità della vita");
    this.Text("NCPDya-Portal-Title", "Portale Pagamento Multe NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "L'NCPD attende con piacere il tuo pagamento!");
    this.Text("NCPDya-Portal-Service", "Pagamento online delle multe per i residenti di Night City");
    this.Text("NCPDya-Portal-District", "Distretto");
    this.Text("NCPDya-Portal-Balance", "Saldo dovuto");
    this.Text("NCPDya-Portal-Total", "Totale dovuto");
    this.Text("NCPDya-Portal-Pay", "Paga");
    this.Text("NCPDya-Portal-PayAll", "Paga tutte le multe");
    this.Text("NCPDya-Portal-Paid", "Pagamento completato.");
    this.Text("NCPDya-Portal-Paying", "Pagamento multe in corso");
    this.Text("NCPDya-Portal-NothingDue", "Nessuna multa da pagare.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Fondi insufficienti.");
    this.Text("NCPDya-Portal-PaymentFailed", "Pagamento non riuscito. Le tue multe sono invariate.");
    this.Text("NCPDya-Portal-ReviewRequired", "Impossibile verificare il pagamento. Controlla i fondi. Pagamenti in pausa.");
    this.Text("NCPDya-Portal-Unavailable", "Registro delle multe non disponibile. Riapri il portale per riprovare.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Centro città");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Prec.");
    this.Text("NCPDya-Portal-Next", "Succ.");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
