module NCPDya.Phase2Probe

// This system and its save fields belong to the test package only.
public class NCPDyaPersistenceProbe extends ScriptableSystem {
  private persistent let m_marker: Int32;
  private let m_recordedReady: Bool;

  public static func GetInstance(gi: GameInstance) -> ref<NCPDyaPersistenceProbe> {
    let systems = GameInstance.GetScriptableSystemsContainer(gi);
    if !IsDefined(systems) {
      return null;
    }
    return systems.Get(NameOf<NCPDyaPersistenceProbe>()) as NCPDyaPersistenceProbe;
  }

  private func OnAttach() -> Void {
    this.m_recordedReady = false;
    FTLog(s"[NCPDya/Phase2Probe] Attach marker=\(this.m_marker)");
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.m_recordedReady = false;
    FTLog(s"[NCPDya/Phase2Probe] Restored marker=\(this.m_marker) saveVersion=\(saveVersion) gameVersion=\(gameVersion)");
  }

  private func OnDetach() -> Void {
    this.m_recordedReady = false;
    FTLog(s"[NCPDya/Phase2Probe] Detach marker=\(this.m_marker)");
  }

  public func RecordReady() -> Void {
    if this.m_recordedReady {
      FTLog("[NCPDya/Phase2Probe] Duplicate Ready ignored");
      return;
    }

    this.m_recordedReady = true;
    let before = this.m_marker;
    // Bound the test write even if an unexpected value is restored.
    if before < 0 || before >= 1000 {
      FTLog(s"[NCPDya/Phase2Probe] Unexpected marker=\(before); left unchanged");
      return;
    }
    this.m_marker = before + 1;
    FTLog(s"[NCPDya/Phase2Probe] Ready before=\(before) after=\(this.m_marker) wasRestored=\(this.WasRestored())");
  }
}

// The observer only forwards a Ready event. All persisted state lives above.
public class NCPDyaPersistenceProbeObserver extends ScriptableService {
  private cb func OnLoad() -> Void {
    GameInstance.GetCallbackSystem().RegisterCallback(n"Session/Ready", this, n"OnSessionReady");
  }

  private cb func OnSessionReady(event: ref<GameSessionEvent>) -> Void {
    let gi = GetGameInstance();
    if event.IsPreGame() || !IsDefined(GetPlayer(gi)) {
      FTLog("[NCPDya/Phase2Probe] Ready ignored: no active player");
      return;
    }

    let probe = NCPDyaPersistenceProbe.GetInstance(gi);
    if !IsDefined(probe) {
      FTLog("[NCPDya/Phase2Probe] Ready failed: probe missing from current container");
      return;
    }
    probe.RecordReady();
  }
}
