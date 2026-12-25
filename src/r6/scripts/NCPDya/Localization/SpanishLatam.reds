module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaSpanishLatam extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Depuración");
    this.Text("NCPDya-Settings-DebugLog", "Activar registro de depuración");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Registra un mensaje de diagnóstico cuando NCPDya registra su configuración.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Multas por distrito");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Registra las multas por separado para cada distrito.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Límite de multa por distrito");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Establece el saldo máximo de multas para cada distrito, en eurodólares.");
    this.Text("NCPDya-Settings-MurderFine", "Multa por asesinato");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Establece la multa por matar a un civil, en eurodólares.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Multa por robo de vehículo");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Establece la multa por robo de vehículo que activa una búsqueda policial, en eurodólares.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Multa por matar a un policía");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Establece la multa por matar a un oficial de policía, en eurodólares.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Reconocimiento policial");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Permite que los oficiales del NCPD inicien una persecución cuando te ven en un distrito donde debes multas.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Denuncias civiles de asesinato");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Permite que testigos civiles denuncien un asesinato a la policía.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Denuncias civiles de robo de auto");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Permite que los civiles llamen a la policía cuando los sacan a la fuerza de su vehículo.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Tiempo de denuncia");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Establece cuántos segundos tarda un testigo en completar una denuncia.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Legalizar ataques a pandilleros y combatientes corporativos");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Exenta los ataques a miembros de pandillas y combatientes corporativos de las reglas de crimen del mod.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Integración con mods de robo de vehículos");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Usa eventos confirmados de búsqueda por robo de mods compatibles de robo de vehículos.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Permitir guardar siendo buscado");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Elimina la restricción de guardado causada por una persecución policial.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Permitir elevadores siendo buscado");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Elimina la restricción de elevadores causada por una persecución policial.");
    this.Text("NCPDya-Settings-Fines", "Multas");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Crímenes y testigos");
    this.Text("NCPDya-Settings-QualityOfLife", "Calidad de vida");
    this.Text("NCPDya-Portal-Title", "Portal de pago de multas del NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "¡El NCPD espera tu pago!");
    this.Text("NCPDya-Portal-Service", "Pago de multas en línea para residentes de Night City");
    this.Text("NCPDya-Portal-District", "Distrito");
    this.Text("NCPDya-Portal-Balance", "Saldo pendiente");
    this.Text("NCPDya-Portal-Total", "Total pendiente");
    this.Text("NCPDya-Portal-Pay", "Pagar");
    this.Text("NCPDya-Portal-PayAll", "Pagar todas las multas");
    this.Text("NCPDya-Portal-Paid", "Pago completado.");
    this.Text("NCPDya-Portal-Paying", "Pagando multas");
    this.Text("NCPDya-Portal-NothingDue", "No tienes multas pendientes.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Fondos insuficientes.");
    this.Text("NCPDya-Portal-PaymentFailed", "Falló el pago. Tus multas no cambiaron.");
    this.Text("NCPDya-Portal-ReviewRequired", "No se pudo verificar el pago. Revisa tus fondos. Los pagos están en pausa.");
    this.Text("NCPDya-Portal-Unavailable", "El registro de multas no está disponible. Vuelve a abrir el portal.");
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
