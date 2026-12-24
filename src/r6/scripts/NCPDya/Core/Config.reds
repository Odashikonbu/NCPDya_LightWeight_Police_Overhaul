module NCPDya.Core

import Codeware.Localization.*
import RedscriptConfigFramework.*

public class NCPDyaConfigProvider extends DVRCF_Provider {
  private let m_districtFinesEnabled: Bool = false;
  private let m_districtFineCap: Int32 = 10000;
  private let m_murderFine: Int32 = 1000;
  private let m_vehicleTheftFine: Int32 = 250;
  private let m_policeKillingFine: Int32 = 1500;
  private let m_policeRecognitionEnabled: Bool = false;
  private let m_murderReportsEnabled: Bool = false;
  private let m_murderReportSeconds: Int32 = 5;
  private let m_legalizeCombatantAttacks: Bool = false;
  private let m_vehicleTheftIntegrationEnabled: Bool = false;
  private let m_policeWithdrawalEnabled: Bool = false;
  private let m_withdrawalThreshold1: Int32 = 3;
  private let m_withdrawalThreshold2: Int32 = 6;
  private let m_withdrawalThreshold3: Int32 = 10;
  private let m_withdrawalThreshold4: Int32 = 15;
  private let m_withdrawalThreshold5: Int32 = 20;
  private let m_withdrawalSeconds: Int32 = 60;
  private let m_allowSaveWhileWanted: Bool = false;
  private let m_allowElevatorsWhileWanted: Bool = false;
  private let m_debugLog: Bool = false;

  public func BuildSchema() -> ref<DVRCF_Schema> {
    return DVRCF_SchemaBuilder.New("NCPDya-Name")
      .Tab("NCPDya-Settings-Fines")
      .Toggle("districtFinesEnabled", "NCPDya-Settings-DistrictFinesEnabled")
      .Tip("NCPDya-Settings-DistrictFinesEnabled-Tip")
      .Slider("districtFineCap", "NCPDya-Settings-DistrictFineCap", 1.0, 100000.0, 1.0, true)
      .Tip("NCPDya-Settings-DistrictFineCap-Tip")
      .Slider("murderFine", "NCPDya-Settings-MurderFine", 0.0, 100000.0, 1.0, true)
      .Tip("NCPDya-Settings-MurderFine-Tip")
      .Slider("vehicleTheftFine", "NCPDya-Settings-VehicleTheftFine", 0.0, 100000.0, 1.0, true)
      .Tip("NCPDya-Settings-VehicleTheftFine-Tip")
      .Slider("policeKillingFine", "NCPDya-Settings-PoliceKillingFine", 0.0, 100000.0, 1.0, true)
      .Tip("NCPDya-Settings-PoliceKillingFine-Tip")
      .Tab("NCPDya-Settings-CrimesAndWitnesses")
      .Toggle("policeRecognitionEnabled", "NCPDya-Settings-PoliceRecognitionEnabled")
      .Tip("NCPDya-Settings-PoliceRecognitionEnabled-Tip")
      .Toggle("murderReportsEnabled", "NCPDya-Settings-MurderReportsEnabled")
      .Tip("NCPDya-Settings-MurderReportsEnabled-Tip")
      .Slider("murderReportSeconds", "NCPDya-Settings-MurderReportSeconds", 1.0, 60.0, 1.0, true)
      .Tip("NCPDya-Settings-MurderReportSeconds-Tip")
      .Toggle("legalizeCombatantAttacks", "NCPDya-Settings-LegalizeCombatantAttacks")
      .Tip("NCPDya-Settings-LegalizeCombatantAttacks-Tip")
      .Toggle("vehicleTheftIntegrationEnabled", "NCPDya-Settings-VehicleTheftIntegrationEnabled")
      .Tip("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip")
      .Tab("NCPDya-Settings-PoliceWithdrawal")
      .Toggle("policeWithdrawalEnabled", "NCPDya-Settings-PoliceWithdrawalEnabled")
      .Tip("NCPDya-Settings-PoliceWithdrawalEnabled-Tip")
      .Slider("withdrawalThreshold1", "NCPDya-Settings-WithdrawalThreshold1", 1.0, 100.0, 1.0, true)
      .Tip("NCPDya-Settings-WithdrawalThreshold1-Tip")
      .Slider("withdrawalThreshold2", "NCPDya-Settings-WithdrawalThreshold2", 1.0, 100.0, 1.0, true)
      .Tip("NCPDya-Settings-WithdrawalThreshold2-Tip")
      .Slider("withdrawalThreshold3", "NCPDya-Settings-WithdrawalThreshold3", 1.0, 100.0, 1.0, true)
      .Tip("NCPDya-Settings-WithdrawalThreshold3-Tip")
      .Slider("withdrawalThreshold4", "NCPDya-Settings-WithdrawalThreshold4", 1.0, 100.0, 1.0, true)
      .Tip("NCPDya-Settings-WithdrawalThreshold4-Tip")
      .Slider("withdrawalThreshold5", "NCPDya-Settings-WithdrawalThreshold5", 1.0, 100.0, 1.0, true)
      .Tip("NCPDya-Settings-WithdrawalThreshold5-Tip")
      .Slider("withdrawalSeconds", "NCPDya-Settings-WithdrawalSeconds", 1.0, 300.0, 1.0, true)
      .Tip("NCPDya-Settings-WithdrawalSeconds-Tip")
      .Tab("NCPDya-Settings-QualityOfLife")
      .Toggle("allowSaveWhileWanted", "NCPDya-Settings-AllowSaveWhileWanted")
      .Tip("NCPDya-Settings-AllowSaveWhileWanted-Tip")
      .Toggle("allowElevatorsWhileWanted", "NCPDya-Settings-AllowElevatorsWhileWanted")
      .Tip("NCPDya-Settings-AllowElevatorsWhileWanted-Tip")
      .Tab("NCPDya-Settings-Debug")
      .Toggle("debugLog", "NCPDya-Settings-DebugLog")
      .Tip("NCPDya-Settings-DebugLog-Tip")
      .Build();
  }

  public func GetBool(key: String) -> Bool {
    switch key {
      case "districtFinesEnabled":
        return this.m_districtFinesEnabled;
      case "policeRecognitionEnabled":
        return this.m_policeRecognitionEnabled;
      case "murderReportsEnabled":
        return this.m_murderReportsEnabled;
      case "legalizeCombatantAttacks":
        return this.m_legalizeCombatantAttacks;
      case "vehicleTheftIntegrationEnabled":
        return this.m_vehicleTheftIntegrationEnabled;
      case "policeWithdrawalEnabled":
        return this.m_policeWithdrawalEnabled;
      case "allowSaveWhileWanted":
        return this.m_allowSaveWhileWanted;
      case "allowElevatorsWhileWanted":
        return this.m_allowElevatorsWhileWanted;
      case "debugLog":
        return this.m_debugLog;
      default:
        return false;
    }
  }

  public func SetBool(key: String, value: Bool) -> Void {
    switch key {
      case "districtFinesEnabled":
        this.m_districtFinesEnabled = value;
        break;
      case "policeRecognitionEnabled":
        this.m_policeRecognitionEnabled = value;
        break;
      case "murderReportsEnabled":
        this.m_murderReportsEnabled = value;
        break;
      case "legalizeCombatantAttacks":
        this.m_legalizeCombatantAttacks = value;
        break;
      case "vehicleTheftIntegrationEnabled":
        this.m_vehicleTheftIntegrationEnabled = value;
        break;
      case "policeWithdrawalEnabled":
        this.m_policeWithdrawalEnabled = value;
        break;
      case "allowSaveWhileWanted":
        this.m_allowSaveWhileWanted = value;
        break;
      case "allowElevatorsWhileWanted":
        this.m_allowElevatorsWhileWanted = value;
        break;
      case "debugLog":
        this.m_debugLog = value;
        break;
    }
  }

  public func GetInt(key: String) -> Int32 {
    switch key {
      case "districtFineCap":
        return this.m_districtFineCap;
      case "murderFine":
        return this.m_murderFine;
      case "vehicleTheftFine":
        return this.m_vehicleTheftFine;
      case "policeKillingFine":
        return this.m_policeKillingFine;
      case "murderReportSeconds":
        return this.m_murderReportSeconds;
      case "withdrawalThreshold1":
        return this.m_withdrawalThreshold1;
      case "withdrawalThreshold2":
        return this.m_withdrawalThreshold2;
      case "withdrawalThreshold3":
        return this.m_withdrawalThreshold3;
      case "withdrawalThreshold4":
        return this.m_withdrawalThreshold4;
      case "withdrawalThreshold5":
        return this.m_withdrawalThreshold5;
      case "withdrawalSeconds":
        return this.m_withdrawalSeconds;
      default:
        return 0;
    }
  }

  public func SetInt(key: String, value: Int32) -> Void {
    switch key {
      case "districtFineCap":
        this.m_districtFineCap = Clamp(value, 1, 100000);
        break;
      case "murderFine":
        this.m_murderFine = Clamp(value, 0, 100000);
        break;
      case "vehicleTheftFine":
        this.m_vehicleTheftFine = Clamp(value, 0, 100000);
        break;
      case "policeKillingFine":
        this.m_policeKillingFine = Clamp(value, 0, 100000);
        break;
      case "murderReportSeconds":
        this.m_murderReportSeconds = Clamp(value, 1, 60);
        break;
      case "withdrawalThreshold1":
        this.m_withdrawalThreshold1 = Clamp(value, 1, 100);
        break;
      case "withdrawalThreshold2":
        this.m_withdrawalThreshold2 = Clamp(value, 1, 100);
        break;
      case "withdrawalThreshold3":
        this.m_withdrawalThreshold3 = Clamp(value, 1, 100);
        break;
      case "withdrawalThreshold4":
        this.m_withdrawalThreshold4 = Clamp(value, 1, 100);
        break;
      case "withdrawalThreshold5":
        this.m_withdrawalThreshold5 = Clamp(value, 1, 100);
        break;
      case "withdrawalSeconds":
        this.m_withdrawalSeconds = Clamp(value, 1, 300);
        break;
    }
  }
}

public class NCPDyaConfigRegistration extends ScriptableService {
  private cb func OnLoad() -> Void {
    let callbacks = GameInstance.GetCallbackSystem();
    callbacks.RegisterCallback(n"Session/Start", this, n"OnSession");
    callbacks.RegisterCallback(n"Session/Ready", this, n"OnSession");
  }

  private cb func OnSession(event: ref<GameSessionEvent>) -> Void {
    // The title may have neither a player nor a cached schema. In game, wait for Ready.
    if Equals(event.GetEventName(), n"Session/Start") && !event.IsPreGame() {
      return;
    }

    let gi = GetGameInstance();
    let registry = DVRCF_Registry.Get(gi);
    if !IsDefined(registry) {
      return;
    }

    // A cached entry must yield to the live provider. Never retain a previous registry.
    let entry = registry.GetEntry("NCPDya");
    if IsDefined(entry) && !entry.fromCache && IsDefined(entry.provider) {
      return;
    }

    let provider = new NCPDyaConfigProvider();
    DVRCF.Register(gi, "NCPDya", "NCPDya-Name", "", provider);
    if provider.GetBool("debugLog") {
      let loc = LocalizationSystem.GetInstance(gi);
      let key = "NCPDya-Settings-Debug";
      let text = IsDefined(loc) ? loc.GetText(key) : "";
      FTLog(s"[NCPDya] \(event.GetEventName()) preGame=\(event.IsPreGame()) player=\(IsDefined(GetPlayer(gi))) native=\(GetLocalizedText(key)) codeware=\(text)");
    }
  }
}
