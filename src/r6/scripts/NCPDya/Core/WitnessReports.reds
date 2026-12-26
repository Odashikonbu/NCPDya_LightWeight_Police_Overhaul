module NCPDya.Core

import RedscriptConfigFramework.*

public class NCPDyaPhoneMappinData extends GameplayRoleMappinData {}

@wrapMethod(WorldMappinsContainerController)
public func CreateMappinUIProfile(mappin: wref<IMappin>, mappinVariant: gamedataMappinVariant, customData: ref<MappinControllerCustomData>) -> MappinUIProfile {
  if IsDefined(mappin) && IsDefined(mappin.GetScriptData() as NCPDyaPhoneMappinData) {
    return MappinUIProfile.Create(
      r"base\\gameplay\\gui\\widgets\\mappins\\interaction\\quick_hack_mappin.inkwidget",
      t"MappinUISpawnProfile.Always",
      t"WorldMappinUIProfile.Default"
    );
  }
  return wrappedMethod(mappin, mappinVariant, customData);
}

@wrapMethod(QuickHackMappinController)
protected cb func OnIntro() -> Bool {
  let result = wrappedMethod();
  if IsDefined(this.GetVisualData() as NCPDyaPhoneMappinData) {
    let atlas = r"base\\gameplay\\gui\\common\\icons\\atlas_common.inkatlas";
    inkImageRef.SetAtlasResource(this.iconWidget, atlas);
    inkImageRef.SetTexturePart(this.iconWidget, n"ico_phone");
    inkImageRef.SetAtlasResource(this.m_iconWidgetActive, atlas);
    inkImageRef.SetTexturePart(this.m_iconWidgetActive, n"ico_phone");
  }
  return result;
}

public class NCPDyaWitnessTicket extends IScriptable {
  public let incident: ref<NCPDyaWitnessIncident>;
  public let witness: wref<NPCPuppet>;
  public let timer: DelayID;
  public let phonePin: NewMappinID;
}

public class NCPDyaWitnessPinCleanup extends DelayCallback {
  public let owner: wref<NCPDyaWitnessReports>;

  public func Call() -> Void {
    if IsDefined(this.owner) {
      this.owner.FlushPins();
    }
  }
}

public class NCPDyaWitnessIncident extends IScriptable {
  public let district: NCPDyaDistrict;
  public let playerPosition: Vector4;
  public let vehicleHijack: Bool;
  public let vehicleID: EntityID;
}

public class NCPDyaWitnessTimeout extends DelayCallback {
  public let owner: wref<NCPDyaWitnessReports>;
  public let ticket: wref<NCPDyaWitnessTicket>;

  public func Call() -> Void {
    if IsDefined(this.owner) && IsDefined(this.ticket) {
      this.owner.Complete(this.ticket);
    }
  }
}

public class NCPDyaWitnessReports extends ScriptableService {
  private let m_active: array<ref<NCPDyaWitnessTicket>>;
  private let m_pendingPins: array<NewMappinID>;
  private let m_cleanupScheduled: Bool;
  private let m_cleanupTimer: DelayID;

  public static func Get() -> ref<NCPDyaWitnessReports> {
    return GameInstance.GetScriptableServiceContainer().GetService(NameOf<NCPDyaWitnessReports>()) as NCPDyaWitnessReports;
  }

  private cb func OnLoad() -> Void {
    let callbacks = GameInstance.GetCallbackSystem();
    callbacks.RegisterCallback(n"Session/BeforeEnd", this, n"OnEnd");
  }

  private cb func OnEnd(event: ref<GameSessionEvent>) -> Void {
    while ArraySize(this.m_active) > 0 {
      this.Remove(ArraySize(this.m_active) - 1, true);
    }
    if this.m_cleanupScheduled {
      GameInstance.GetDelaySystem(GetGameInstance()).CancelCallback(this.m_cleanupTimer);
      this.FlushPins();
    }
  }

  public func Route(victim: ref<NPCPuppet>, state: ref<NCPDyaCrimeState>) -> Void {
    if !IsDefined(state) || state.witnessRouted || !NCPDyaCrimeEvents.IsCivilianMurderCandidate(state.latest) {
      return;
    }
    let gi = victim.GetGame();
    let player = GetPlayer(gi);
    if !IsDefined(player) || !DVRCF.GetBool(gi, "NCPDya", "murderReportsEnabled") {
      return;
    }
    let crime = state.latest;
    let prevention = player.GetPreventionSystem();
    if !IsDefined(prevention) || !prevention.CanPreventionReactToInput() {
      return;
    }
    let seconds = DVRCF.GetInt(gi, "NCPDya", "murderReportSeconds");
    if seconds < 1 || seconds > 60 {
      return;
    }
    let origin = victim.GetWorldPosition();
    let playerPosition = player.GetWorldPosition();
    // Keep a bounded search near the incident instead of expanding long-range shots.
    if Vector4.Distance(origin, playerPosition) > 30.0 {
      return;
    }
    state.witnessRouted = true;
    let query: TargetSearchQuery;
    query.testedSet = TargetingSet.Complete;
    query.searchFilter = TSF_NPC();
    query.maxDistance = 30.0 + Vector4.Distance(origin, playerPosition);
    query.filterObjectByDistance = true;
    query.includeSecondaryTargets = true;
    query.ignoreInstigator = true;
    let parts: array<TS_TargetPartInfo>;
    GameInstance.GetTargetingSystem(gi).GetTargetParts(player, query, parts);

    let incident = new NCPDyaWitnessIncident();
    incident.district = crime.playerDistrictAtEvent;
    incident.playerPosition = playerPosition;
    let seen: array<EntityID>;
    let i = 0;
    let count = 0;
    while i < ArraySize(parts) && count < 4 && ArraySize(this.m_active) < 24 {
      let component = TS_TargetPartInfo.GetComponent(parts[i]);
      i += 1;
      if IsDefined(component) {
        let witness = component.GetEntity() as NPCPuppet;
        if IsDefined(witness) && NotEquals(witness.GetEntityID(), crime.victim)
          && !ArrayContains(seen, witness.GetEntityID()) {
          ArrayPush(seen, witness.GetEntityID());
          if this.CanWitness(witness, victim, player) {
            this.Schedule(witness, incident, Cast<Float>(seconds));
            count += 1;
          }
        }
      }
    }
    if DVRCF.GetBool(gi, "NCPDya", "debugLog") {
      FTLog("[NCPDya/Witness] death candidates=" + IntToString(ArraySize(seen))
        + " scheduled=" + IntToString(count));
    }
  }

  private func CanWitness(witness: ref<NPCPuppet>, victim: ref<NPCPuppet>, player: ref<PlayerPuppet>) -> Bool {
    if !this.IsEligible(witness) || this.IsReporting(witness) {
      return false;
    }
    let origin = witness.GetWorldPosition();
    let target = victim.GetWorldPosition();
    if Vector4.Distance(origin, target) > 30.0 {
      return false;
    }
    // The dead victim may already have been removed from active sense tracking.
    let eye = origin + Vector4(0.0, 0.0, 1.60, 0.0);
    let body = target + Vector4(0.0, 0.0, 0.90, 0.0);
    let ray = body - eye;
    if Vector4.Length(ray) < 0.05 || Vector4.Dot(Vector4.Normalize(ray), witness.GetWorldForward()) < 0.50 {
      return false;
    }
    let hit: TraceResult;
    let spatial = GameInstance.GetSpatialQueriesSystem(witness.GetGame());
    if !IsDefined(spatial) || spatial.SyncRaycastByCollisionPreset(eye, body, n"World Static", hit, true) {
      return false;
    }
    let senses = witness.GetSensesComponent();
    // Neutral pedestrians need not have started actively tracking the player.
    if IsDefined(senses) && senses.IsAgentVisible(player) {
      return true;
    }
    let playerChest = player.GetWorldPosition() + Vector4(0.0, 0.0, 1.20, 0.0);
    let toPlayer = playerChest - eye;
    return Vector4.Length(toPlayer) >= 0.05
      && Vector4.Dot(Vector4.Normalize(toPlayer), witness.GetWorldForward()) >= 0.50
      && !spatial.SyncRaycastByCollisionPreset(eye, playerChest, n"World Static", hit, true);
  }

  public func ReportHijack(gi: GameInstance, vehicleID: EntityID, player: wref<GameObject>, occupant: ref<NPCPuppet>, source: String) -> Void {
    if !EntityID.IsDefined(vehicleID) || !NCPDyaCrimeEvents.IsPlayer(player)
      || !DVRCF.GetBool(gi, "NCPDya", "vehicleHijackReportsEnabled") || ArraySize(this.m_active) >= 24 {
      return;
    }
    if !this.IsEligible(occupant) || this.IsReporting(occupant) {
      return;
    }
    let seconds = DVRCF.GetInt(gi, "NCPDya", "murderReportSeconds");
    if seconds < 1 || seconds > 60 {
      return;
    }
    let incident: ref<NCPDyaWitnessIncident>;
    let count = 0;
    for ticket in this.m_active {
      if ticket.incident.vehicleHijack && Equals(ticket.incident.vehicleID, vehicleID) {
        incident = ticket.incident;
        count += 1;
      }
    }
    if count >= 4 {
      return;
    }
    if !IsDefined(incident) {
      incident = new NCPDyaWitnessIncident();
      incident.vehicleHijack = true;
      incident.vehicleID = vehicleID;
      incident.district = NCPDyaDistrictResolver.Current(gi);
      incident.playerPosition = player.GetWorldPosition();
    }
    // Police input can be temporarily locked during the entry animation.
    // Start the visual report now, and check police input at completion.
    this.Schedule(occupant, incident, Cast<Float>(seconds));
    if DVRCF.GetBool(gi, "NCPDya", "debugLog") {
      FTLog("[NCPDya/Witness] hijack source=" + source + " scheduled=1");
    }
  }

  private func IsEligible(witness: wref<NPCPuppet>) -> Bool {
    if !IsDefined(witness) || !witness.IsActive() {
      return false;
    }
    let subject = NCPDyaCrimeClassifier.Classify(witness);
    return Equals(subject.kind, NCPDyaVictimKind.Civilian) && !subject.protectedSubject;
  }

  private func IsReporting(witness: wref<NPCPuppet>) -> Bool {
    for ticket in this.m_active {
      if Equals(ticket.witness, witness) {
        return true;
      }
    }
    return false;
  }

  private func Schedule(witness: wref<NPCPuppet>, incident: ref<NCPDyaWitnessIncident>, seconds: Float) -> Void {
    let ticket = new NCPDyaWitnessTicket();
    ticket.witness = witness;
    ticket.incident = incident;
    let callback = new NCPDyaWitnessTimeout();
    callback.owner = this;
    callback.ticket = ticket;
    ArrayPush(this.m_active, ticket);
    ticket.timer = GameInstance.GetDelaySystem(GetGameInstance()).DelayCallback(callback, seconds, true);
    this.RegisterPhonePin(ticket);
  }

  private func RegisterPhonePin(ticket: ref<NCPDyaWitnessTicket>) -> Void {
    let gi = GetGameInstance();
    let witness = ticket.witness;
    let mappins = GameInstance.GetMappinSystem(gi);
    if IsDefined(mappins) && IsDefined(witness) {
      let visualData = new NCPDyaPhoneMappinData();
      visualData.m_progressBarContext = EProgressBarContext.PhoneCall;
      let pin: MappinData;
      pin.mappinType = t"Mappins.DeviceMappinDefinition";
      pin.variant = gamedataMappinVariant.PhoneCallVariant;
      pin.scriptData = visualData;
      pin.active = true;
      pin.visibleThroughWalls = false;
      let slot = witness.GetPhoneCallIndicatorSlotName();
      let slots = witness.GetUISlotComponent();
      let transform: WorldTransform;
      if IsDefined(slots) && slots.GetSlotTransform(slot, transform) {
        ticket.phonePin = mappins.RegisterMappinWithObject(pin, witness, slot);
      }
      if ticket.phonePin.value == 0ul {
        let headPosition: Vector4;
        if AIActionHelper.GetTargetSlotPosition(witness, n"Head", headPosition) {
          ticket.phonePin = mappins.RegisterMappinWithObject(pin, witness, n"Head", Vector3(0.0, 0.0, 0.30));
        }
      }
      if ticket.phonePin.value == 0ul {
        let rootSlot: CName;
        ticket.phonePin = mappins.RegisterMappinWithObject(pin, witness, rootSlot, Vector3(0.0, 0.0, 1.95));
      }
      if ticket.phonePin.value != 0ul {
        mappins.SetMappinActive(ticket.phonePin, true);
      }
    }
    if DVRCF.GetBool(gi, "NCPDya", "debugLog") {
      FTLog("[NCPDya/Witness] phone pin registered=" + (ticket.phonePin.value != 0ul ? "true" : "false"));
    }
  }

  public func Cancel(witness: wref<NPCPuppet>) -> Void {
    let i = ArraySize(this.m_active) - 1;
    while i >= 0 {
      if Equals(this.m_active[i].witness, witness) {
        this.Remove(i, true);
      }
      i -= 1;
    }
  }

  public func CancelHijackReports() -> Void {
    let i = ArraySize(this.m_active) - 1;
    while i >= 0 {
      if this.m_active[i].incident.vehicleHijack {
        this.Remove(i, true);
      }
      i -= 1;
    }
  }

  private func Remove(index: Int32, cancelTimer: Bool) -> Void {
    let ticket = this.m_active[index];
    ArrayErase(this.m_active, index);
    if cancelTimer {
      GameInstance.GetDelaySystem(GetGameInstance()).CancelCallback(ticket.timer);
    }
    if ticket.phonePin.value != 0ul {
      ArrayPush(this.m_pendingPins, ticket.phonePin);
      if !this.m_cleanupScheduled {
        let cleanup = new NCPDyaWitnessPinCleanup();
        cleanup.owner = this;
        this.m_cleanupScheduled = true;
        this.m_cleanupTimer = GameInstance.GetDelaySystem(GetGameInstance()).DelayCallback(cleanup, 0.01, false);
      }
    }
  }

  public func FlushPins() -> Void {
    let mappins = GameInstance.GetMappinSystem(GetGameInstance());
    if IsDefined(mappins) {
      for pin in this.m_pendingPins {
        mappins.UnregisterMappin(pin);
      }
    }
    ArrayClear(this.m_pendingPins);
    this.m_cleanupScheduled = false;
  }

  public func Complete(ticket: wref<NCPDyaWitnessTicket>) -> Void {
    let i = 0;
    while i < ArraySize(this.m_active) {
      let candidate: wref<NCPDyaWitnessTicket> = this.m_active[i];
      if Equals(candidate, ticket) {
        break;
      }
      i += 1;
    }
    if i >= ArraySize(this.m_active) {
      return;
    }
    let incident = ticket.incident;
    let eligible = this.IsEligible(ticket.witness);
    let gi = GetGameInstance();
    let player = GetPlayer(gi);
    this.Remove(i, false);
    let enabled = incident.vehicleHijack ? "vehicleHijackReportsEnabled" : "murderReportsEnabled";
    if !eligible || !IsDefined(player) || !DVRCF.GetBool(gi, "NCPDya", enabled) {
      return;
    }
    let prevention = player.GetPreventionSystem();
    if !IsDefined(prevention) || !prevention.CanPreventionReactToInput() {
      return;
    }
    i = ArraySize(this.m_active) - 1;
    while i >= 0 {
      if Equals(this.m_active[i].incident, incident) {
        this.Remove(i, true);
      }
      i -= 1;
    }
    if incident.vehicleHijack {
      prevention.NCPDyaProcessHijackReport(incident);
      return;
    }
    let ledger = NCPDyaFineLedger.GetInstance(gi);
    let applied: Int32;
    if IsDefined(ledger) {
      ledger.AddFine(incident.district, DVRCF.GetInt(gi, "NCPDya", "murderFine"), applied);
    }
    PreventionSystem.CrimeWitnessRequestToPreventionSystem(gi, incident.playerPosition);
    if DVRCF.GetBool(gi, "NCPDya", "debugLog") {
      FTLog("[NCPDya/Witness] report queued district=" + IntToString(EnumInt(incident.district))
        + " fineApplied=" + IntToString(applied));
    }
  }
}

@wrapMethod(NPCPuppet)
protected cb func OnDetach() -> Bool {
  let reports = NCPDyaWitnessReports.Get();
  if IsDefined(reports) {
    reports.Cancel(this);
  }
  return wrappedMethod();
}

@wrapMethod(PreventionSystem)
protected final func OnPreventionDamage(evt: ref<PreventionDamage>) -> Void {
  if IsDefined(evt) && evt.isTargetKilled {
    let victim = evt.target as NPCPuppet;
    let state = NCPDyaCrimeEvents.State(victim, false);
    if IsDefined(state) && NCPDyaCrimeEvents.IsCivilianMurderCandidate(state.latest) {
      let reports = NCPDyaWitnessReports.Get();
      if IsDefined(reports) {
        reports.Route(victim, state);
      }
      if state.witnessRouted && DVRCF.GetBool(victim.GetGame(), "NCPDya", "murderReportsEnabled") {
        return;
      }
    }
  }
  wrappedMethod(evt);
}

@wrapMethod(StimBroadcasterComponent)
public final func SetSingleActiveStimuli(contextOwner: wref<GameObject>, gdStimType: gamedataStimType, opt lifetime: Float, opt radius: Float, opt investigateData: stimInvestigateData, opt propagationChange: Bool) -> Void {
  if Equals(gdStimType, gamedataStimType.IllegalAction) && NCPDyaCrimeEvents.IsPlayer(this.GetOwner()) {
    let victim = investigateData.victimEntity as NPCPuppet;
    if IsDefined(victim) && IsDefined(contextOwner) && Equals(victim.GetEntityID(), contextOwner.GetEntityID()) {
      let state = NCPDyaCrimeEvents.State(victim, false);
      if IsDefined(state) && NCPDyaCrimeEvents.IsCivilianMurderCandidate(state.latest) {
        let reports = NCPDyaWitnessReports.Get();
        if IsDefined(reports) {
          reports.Route(victim, state);
        }
        if state.witnessRouted && DVRCF.GetBool(victim.GetGame(), "NCPDya", "murderReportsEnabled") {
          return;
        }
      }
    }
  }
  wrappedMethod(contextOwner, gdStimType, lifetime, radius, investigateData, propagationChange);
}
