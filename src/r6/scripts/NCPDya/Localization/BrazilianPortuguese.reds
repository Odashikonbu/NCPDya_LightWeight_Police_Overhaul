module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaBrazilianPortuguese extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Depuração");
    this.Text("NCPDya-Settings-DebugLog", "Ativar registro de depuração");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Registra uma mensagem de diagnóstico quando o NCPDya registra suas configurações.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Multas por Distrito");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Controla as multas separadamente para cada distrito.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Limite de Multa por Distrito");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Define o saldo máximo de multas para cada distrito, em eurodólares.");
    this.Text("NCPDya-Settings-MurderFine", "Multa por Homicídio");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Define a multa por matar um civil, em eurodólares.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Multa por Roubo de Veículo");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Define a multa por roubo de veículo que aciona uma resposta policial, em eurodólares.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Multa por Matar Policial");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Define a multa por matar um policial, em eurodólares.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Reconhecimento Policial");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Permite que policiais da NCPD iniciem uma perseguição ao avistar você em um distrito onde você deve multas.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Denúncias Civis de Homicídio");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Permite que testemunhas civis denunciem um homicídio à polícia.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Denúncias Civis de Roubo de Veículo");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Permite que civis chamem a polícia quando são expulsos de seus veículos.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Tempo de Denúncia");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Define quantos segundos uma testemunha leva para concluir uma denúncia.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Legalizar Ataques a Gangues e Combatentes Corporativos");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Isenta ataques a membros de gangues e combatentes corporativos das regras de crime do mod.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Integração com Mods de Roubo de Veículo");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Usa eventos confirmados de procura ligados a roubo de mods de roubo de veículo compatíveis.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Permitir Salvar Enquanto Procurado");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Remove a restrição de salvamento causada por perseguição policial.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Permitir Elevadores Enquanto Procurado");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Remove a restrição de elevadores causada por perseguição policial.");
    this.Text("NCPDya-Settings-Fines", "Multas");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Crimes e Testemunhas");
    this.Text("NCPDya-Settings-QualityOfLife", "Qualidade de Vida");
    this.Text("NCPDya-Portal-Title", "Portal de Pagamento de Multas da NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "A NCPD aguarda o seu pagamento!");
    this.Text("NCPDya-Portal-Service", "Pagamento Online de Multas para Moradores de Night City");
    this.Text("NCPDya-Portal-District", "Distrito");
    this.Text("NCPDya-Portal-Balance", "Saldo Pendente");
    this.Text("NCPDya-Portal-Total", "Total Pendente");
    this.Text("NCPDya-Portal-Pay", "Pagar");
    this.Text("NCPDya-Portal-PayAll", "Pagar Todas as Multas");
    this.Text("NCPDya-Portal-Paid", "Pagamento concluído.");
    this.Text("NCPDya-Portal-Paying", "Pagando multas");
    this.Text("NCPDya-Portal-NothingDue", "Nenhuma multa pendente.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Fundos insuficientes.");
    this.Text("NCPDya-Portal-PaymentFailed", "Falha no pagamento. Suas multas não foram alteradas.");
    this.Text("NCPDya-Portal-ReviewRequired", "Não foi possível verificar o pagamento. Verifique seus fundos. Pagamentos pausados.");
    this.Text("NCPDya-Portal-Unavailable", "O registro de multas está indisponível. Reabra o portal para tentar novamente.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Centro da Cidade");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Ant.");
    this.Text("NCPDya-Portal-Next", "Próx.");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
