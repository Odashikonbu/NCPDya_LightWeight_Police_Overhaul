module NCPDya.Core

import RedscriptConfigFramework.*

public enum NCPDyaIncidentKind {
  None = 0,
  Assault = 1,
  Defeat = 2,
  Death = 3
}

public struct NCPDyaIncident {
  public let kind: NCPDyaIncidentKind;
  public let victim: EntityID;
  public let subject: NCPDyaVictimInfo;
  public let attributedToPlayer: Bool;
  // The vanilla district stack describes the player, not a remote victim.
  public let playerDistrictAtEvent: NCPDyaDistrict;
}

public class NCPDyaCrimeSession extends IScriptable {}

public class NCPDyaCrimeState extends IScriptable {
  public let session: wref<NCPDyaCrimeSession>;
  public let latest: NCPDyaIncident;
  public let hasAssault: Bool;
  public let lastAttackTime: Float;
  public let pendingDefeat: Bool;
  public let defeated: Bool;
  public let death: Bool;
  public let defeatDistrict: NCPDyaDistrict;
  public let rewardScope: NCPDyaIncidentKind;
  public let witnessRouted: Bool;
  public let policeFineProcessed: Bool;
}

@addField(NPCPuppet)
private let m_ncpdyaCrimeState: ref<NCPDyaCrimeState>;

public class NCPDyaCrimeEvents extends ScriptableService {
  private let m_session: ref<NCPDyaCrimeSession>;

  private cb func OnLoad() -> Void {
    let callbacks = GameInstance.GetCallbackSystem();
    callbacks.RegisterCallback(n"Session/Ready", this, n"OnReady");
    callbacks.RegisterCallback(n"Session/BeforeEnd", this, n"OnEnd");
  }

  private cb func OnReady(event: ref<GameSessionEvent>) -> Void {
    if !event.IsPreGame() && IsDefined(GetPlayer(GetGameInstance())) && !IsDefined(this.m_session) {
      this.m_session = new NCPDyaCrimeSession();
    }
  }

  private cb func OnEnd(event: ref<GameSessionEvent>) -> Void {
    this.m_session = null;
  }

  public static func IsPlayer(instigator: wref<GameObject>) -> Bool {
    return IsDefined(instigator) && instigator.IsPlayer();
  }

  public static func State(victim: ref<NPCPuppet>, create: Bool) -> ref<NCPDyaCrimeState> {
    if !IsDefined(victim) {
      return null;
    }
    let service = GameInstance.GetScriptableServiceContainer().GetService(NameOf<NCPDyaCrimeEvents>()) as NCPDyaCrimeEvents;
    if !IsDefined(service) || !IsDefined(service.m_session) {
      return null;
    }
    let session: wref<NCPDyaCrimeSession> = service.m_session;
    let state = victim.m_ncpdyaCrimeState;
    if IsDefined(state) && Equals(state.session, session) {
      return state;
    }
    if !create {
      return null;
    }
    state = new NCPDyaCrimeState();
    state.session = session;
    victim.m_ncpdyaCrimeState = state;
    return state;
  }

  public static func ReadLatest(victim: ref<NPCPuppet>, out incident: NCPDyaIncident) -> Bool {
    let state = NCPDyaCrimeEvents.State(victim, false);
    if !IsDefined(state) || Equals(state.latest.kind, NCPDyaIncidentKind.None) {
      return false;
    }
    incident = state.latest;
    return true;
  }

  public static func IsCivilianMurderCandidate(incident: NCPDyaIncident) -> Bool {
    return Equals(incident.kind, NCPDyaIncidentKind.Death)
      && incident.attributedToPlayer
      && Equals(incident.subject.kind, NCPDyaVictimKind.Civilian)
      && !incident.subject.protectedSubject;
  }

  public static func Record(victim: ref<NPCPuppet>, state: ref<NCPDyaCrimeState>, kind: NCPDyaIncidentKind, district: NCPDyaDistrict, logEvent: Bool) -> Void {
    let incident: NCPDyaIncident;
    incident.kind = kind;
    incident.victim = victim.GetEntityID();
    incident.subject = NCPDyaCrimeClassifier.Classify(victim);
    incident.attributedToPlayer = true;
    incident.playerDistrictAtEvent = district;
    state.latest = incident;
    if logEvent && DVRCF.GetBool(victim.GetGame(), "NCPDya", "debugLog") {
      let affiliation = incident.subject.hasAffiliation ? IntToString(EnumInt(incident.subject.affiliation)) : "unknown";
      FTLog("[NCPDya/Crime] kind=" + IntToString(EnumInt(kind))
        + " victim=" + EntityID.ToDebugString(incident.victim)
        + " class=" + IntToString(EnumInt(incident.subject.kind))
        + " affiliation=" + affiliation
        + " combatant=" + (incident.subject.combatant ? "true" : "false")
        + " protected=" + (incident.subject.protectedSubject ? "true" : "false")
        + " playerDistrict=" + IntToString(EnumInt(district)));
    }
  }
}

@wrapMethod(ScriptedPuppet)
protected cb func OnDamageReceived(evt: ref<gameDamageReceivedEvent>) -> Bool {
  let victim = this as NPCPuppet;
  if IsDefined(victim) && IsDefined(evt) && evt.totalDamageReceived > 0.0 && IsDefined(evt.hitEvent)
    && IsDefined(evt.hitEvent.attackData) && NCPDyaCrimeEvents.IsPlayer(evt.hitEvent.attackData.GetInstigator())
    && !evt.hitEvent.attackData.HasFlag(hitFlag.TargetWasAlreadyDeadNoStatPool) {
    let state = NCPDyaCrimeEvents.State(victim, true);
    let time = evt.hitEvent.attackData.GetAttackTime();
    if IsDefined(state) && !state.death && !state.defeated && !state.pendingDefeat
      && (!state.hasAssault || time > state.lastAttackTime) {
      let first = !state.hasAssault;
      state.hasAssault = true;
      state.lastAttackTime = time;
      NCPDyaCrimeEvents.Record(victim, state, NCPDyaIncidentKind.Assault, NCPDyaDistrictResolver.Current(victim.GetGame()), first);
    }
  }
  return wrappedMethod(evt);
}

@wrapMethod(ScriptedPuppet)
protected cb func OnDefeated(evt: ref<DefeatedEvent>) -> Bool {
  let victim = this as NPCPuppet;
  let reports = NCPDyaWitnessReports.Get();
  if IsDefined(victim) && IsDefined(reports) {
    reports.Cancel(victim);
  }
  let state = NCPDyaCrimeEvents.State(victim, true);
  if IsDefined(state) && !state.pendingDefeat && !state.defeated && !state.death {
    state.pendingDefeat = true;
    state.defeatDistrict = NCPDyaDistrictResolver.Current(victim.GetGame());
  }
  return wrappedMethod(evt);
}

@wrapMethod(ScriptedPuppet)
protected cb func OnDeath(evt: ref<gameDeathEvent>) -> Bool {
  let victim = this as NPCPuppet;
  let reports = NCPDyaWitnessReports.Get();
  if IsDefined(victim) && IsDefined(reports) {
    reports.Cancel(victim);
  }
  let state = NCPDyaCrimeEvents.State(victim, true);
  if IsDefined(state) && !state.death {
    // A death attributed to someone else must also close the episode.
    state.death = true;
    state.pendingDefeat = false;
    if IsDefined(evt) && NCPDyaCrimeEvents.IsPlayer(evt.instigator) {
      NCPDyaCrimeEvents.Record(victim, state, NCPDyaIncidentKind.Death, NCPDyaDistrictResolver.Current(victim.GetGame()), true);
      if IsDefined(reports) {
        reports.Route(victim, state);
      }
    }
  }
  return wrappedMethod(evt);
}

@wrapMethod(ScriptedPuppet)
protected cb func OnResurrect(evt: ref<ResurrectEvent>) -> Bool {
  let victim = this as NPCPuppet;
  if IsDefined(victim) {
    victim.m_ncpdyaCrimeState = null;
  }
  return wrappedMethod(evt);
}
