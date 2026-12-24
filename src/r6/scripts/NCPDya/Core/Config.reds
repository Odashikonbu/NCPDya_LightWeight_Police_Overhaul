module NCPDya.Core

import Codeware.Localization.*
import RedscriptConfigFramework.*

public class NCPDyaConfigProvider extends DVRCF_Provider {
  private let m_debugLog: Bool = false;

  public func BuildSchema() -> ref<DVRCF_Schema> {
    // RCF localizes rows in place and hides the tab bar for a single tab.
    return DVRCF_SchemaBuilder.New("NCPDya-Name")
      .Tab("NCPDya-Settings-Debug")
      .Group("NCPDya-Settings-Debug")
      .Toggle("debugLog", "NCPDya-Settings-DebugLog")
      .Tip("NCPDya-Settings-DebugLog-Tip")
      .Build();
  }

  public func GetBool(key: String) -> Bool {
    return Equals(key, "debugLog") && this.m_debugLog;
  }

  public func SetBool(key: String, value: Bool) -> Void {
    if Equals(key, "debugLog") {
      this.m_debugLog = value;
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
