module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaSpanish extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Depuración");
    this.Text("NCPDya-Settings-DebugLog", "Activar registro de depuración");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Registra un mensaje de diagnóstico cuando NCPDya registra sus ajustes.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Multas por distrito");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Controla las multas por separado en cada distrito.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Límite de multa por distrito");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Establece el saldo máximo de multas por distrito, en eurodólares.");
    this.Text("NCPDya-Settings-MurderFine", "Multa por asesinato");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Establece la multa por matar a un civil, en eurodólares.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Multa por robo de vehículo");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Establece la multa por un robo de vehículo que active una alerta policial, en eurodólares.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Multa por matar a un policía");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Establece la multa por matar a un agente de policía, en eurodólares.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Reconocimiento policial");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Permite que los agentes del NCPD inicien una persecución si te ven en un distrito donde debes multas.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Denuncias civiles por asesinato");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Permite que los testigos civiles denuncien un asesinato a la policía.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Denuncias civiles por robo de coche");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Permite que los civiles llamen a la policía cuando los sacan a la fuerza de su vehículo.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Tiempo de denuncia");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Establece cuántos segundos tarda un testigo en completar una denuncia.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Legalizar ataques a pandilleros y combatientes corporativos");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Excluye los ataques a miembros de bandas y combatientes corporativos de las reglas de crimen del mod.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Integración con mods de robo de vehículos");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Usa eventos confirmados de búsqueda por robo procedentes de mods compatibles.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Permitir guardar en busca y captura");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Elimina la restricción de guardado provocada por una persecución policial.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Permitir ascensores en busca y captura");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Elimina la restricción de ascensores provocada por una persecución policial.");
    this.Text("NCPDya-Settings-Fines", "Multas");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Crímenes y testigos");
    this.Text("NCPDya-Settings-QualityOfLife", "Comodidad");
    this.Text("NCPDya-Portal-Title", "Portal de pago de multas del NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "¡El NCPD espera su pago!");
    this.Text("NCPDya-Portal-Service", "Pago de multas en línea para residentes de Night City");
    this.Text("NCPDya-Portal-District", "Distrito");
    this.Text("NCPDya-Portal-Balance", "Saldo pendiente");
    this.Text("NCPDya-Portal-Total", "Total pendiente");
    this.Text("NCPDya-Portal-Pay", "Pagar");
    this.Text("NCPDya-Portal-PayAll", "Pagar todas las multas");
    this.Text("NCPDya-Portal-Paid", "Pago completado.");
    this.Text("NCPDya-Portal-Paying", "Pagando multas");
    this.Text("NCPDya-Portal-NothingDue", "No hay multas pendientes.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Fondos insuficientes.");
    this.Text("NCPDya-Portal-PaymentFailed", "Error en el pago. Sus multas no han cambiado.");
    this.Text("NCPDya-Portal-ReviewRequired", "No se pudo verificar el pago. Revise sus fondos. Pagos en pausa.");
    this.Text("NCPDya-Portal-Unavailable", "El registro de multas no está disponible. Vuelva a abrir el portal.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Centro de la ciudad");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Ant.");
    this.Text("NCPDya-Portal-Next", "Sig.");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
