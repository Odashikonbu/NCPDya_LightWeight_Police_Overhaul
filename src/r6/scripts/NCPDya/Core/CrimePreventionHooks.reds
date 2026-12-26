module NCPDya.Core

import RedscriptConfigFramework.*

@wrapMethod(PreventionSystem)
private final func CalculateCrimeScoreForNPC(request: ref<PreventionDamageRequest>) -> Void {
  let previousScore = this.m_totalCrimeScore;
  wrappedMethod(request);
  if !request.isTargetKilled || this.m_totalCrimeScore <= previousScore {
    return;
  }

  let gi = this.GetGameInstance();
  let victim = GameInstance.FindEntityByID(gi, request.targetID) as NPCPuppet;
  let state = NCPDyaCrimeEvents.State(victim, false);
  if !IsDefined(state) || state.policeFineProcessed {
    return;
  }
  let crime = state.latest;
  if NotEquals(crime.kind, NCPDyaIncidentKind.Death) || !crime.attributedToPlayer
    || NotEquals(crime.victim, request.targetID) || !crime.subject.hasAffiliation
    || NotEquals(crime.subject.kind, NCPDyaVictimKind.Police) || crime.subject.protectedSubject {
    return;
  }

  state.policeFineProcessed = true;
  let ledger = NCPDyaFineLedger.GetInstance(gi);
  let applied: Int32;
  if IsDefined(ledger) {
    ledger.AddFine(crime.playerDistrictAtEvent, DVRCF.GetInt(gi, "NCPDya", "policeKillingFine"), applied);
  }
  if DVRCF.GetBool(gi, "NCPDya", "debugLog") {
    FTLog("[NCPDya/Crime] police killing district=" + IntToString(EnumInt(crime.playerDistrictAtEvent))
      + " fineApplied=" + IntToString(applied));
  }
}

@wrapMethod(DamageSystem)
private final func SendDamageRequestToPreventionSystem(hit: ref<gameHitEvent>) -> Void {
  if IsDefined(hit) && IsDefined(hit.attackData) && NCPDyaCrimeEvents.IsPlayer(hit.attackData.GetInstigator()) {
    if NCPDyaCrimeClassifier.IsExempt(hit.target as NPCPuppet) {
      return;
    }
  }
  wrappedMethod(hit);
}

@wrapMethod(PreventionSystem)
public final static func ShouldPreventionSystemReactToDamageDealt(puppet: wref<ScriptedPuppet>) -> Bool {
  return !NCPDyaCrimeClassifier.IsExempt(puppet as NPCPuppet) && wrappedMethod(puppet);
}

@wrapMethod(PreventionSystem)
public final static func ShouldPreventionSystemReactToCombat(puppet: wref<ScriptedPuppet>) -> Bool {
  return !NCPDyaCrimeClassifier.IsExempt(puppet as NPCPuppet) && wrappedMethod(puppet);
}

@wrapMethod(ScriptedPuppet)
protected func HandleDeath(instigator: wref<GameObject>) -> Void {
  let state = NCPDyaCrimeEvents.State(this as NPCPuppet, false);
  if !IsDefined(state) || !state.death || !NCPDyaCrimeEvents.IsPlayer(instigator) {
    wrappedMethod(instigator);
    return;
  }
  let previous = state.rewardScope;
  state.rewardScope = NCPDyaIncidentKind.Death;
  wrappedMethod(instigator);
  state.rewardScope = previous;
}

@wrapMethod(ScriptedPuppet)
protected final func HandleDefeated() -> Void {
  let state = NCPDyaCrimeEvents.State(this as NPCPuppet, false);
  if !IsDefined(state) || !state.pendingDefeat || state.death || state.defeated {
    wrappedMethod();
    return;
  }
  let previous = state.rewardScope;
  state.rewardScope = NCPDyaIncidentKind.Defeat;
  wrappedMethod();
  state.rewardScope = previous;
  state.pendingDefeat = false;
  state.defeated = true;
}

@wrapMethod(GameObject)
private final func CheckIfPreventionShouldReact(const damageDealers: script_ref<array<wref<GameObject>>>) -> Void {
  let victim = this as NPCPuppet;
  // A mixed dealer pool does not establish that the player caused this outcome.
  if ArraySize(Deref(damageDealers)) == 1 && NCPDyaCrimeEvents.IsPlayer(Deref(damageDealers)[0]) {
    let state = NCPDyaCrimeEvents.State(victim, false);
    if IsDefined(state) && NotEquals(state.rewardScope, NCPDyaIncidentKind.None) {
      if Equals(state.rewardScope, NCPDyaIncidentKind.Defeat) && state.pendingDefeat {
        state.pendingDefeat = false;
        NCPDyaCrimeEvents.Record(victim, state, NCPDyaIncidentKind.Defeat, state.defeatDistrict, true);
      }
      if Equals(state.rewardScope, NCPDyaIncidentKind.Death)
        && NCPDyaCrimeEvents.IsCivilianMurderCandidate(state.latest)
        && DVRCF.GetBool(victim.GetGame(), "NCPDya", "murderReportsEnabled") {
        return;
      }
    }
  }
  // The vanilla notification applies to any pool containing the player. Exempt the
  // victim here without attributing a death or defeat to the player.
  if NCPDyaCrimeClassifier.IsExempt(victim) {
    return;
  }
  wrappedMethod(damageDealers);
}

@wrapMethod(ReactionManagerComponent)
private final func ProcessReactionOutput(stimData: ref<StimEventTaskData>, stimParams: StimParams) -> Void {
  let responder = this.GetOwnerPuppet();
  if IsDefined(responder) && (responder.IsPrevention() || responder.IsCharacterCivilian() || responder.IsCrowd())
    && IsDefined(stimData)
    && IsDefined(stimData.cachedEvt) && NCPDyaCrimeEvents.IsPlayer(stimData.cachedEvt.sourceObject)
    && DVRCF.GetBool(responder.GetGame(), "NCPDya", "legalizeCombatantAttacks") {
    stimParams.reactionOutput.reactionBehavior = gamedataOutput.Ignore;
  }
  wrappedMethod(stimData, stimParams);
}

@wrapMethod(AIActionHelper)
public final static func TryChangingAttitudeToHostile(owner: ref<ScriptedPuppet>, target: ref<GameObject>) -> Bool {
  if IsDefined(owner) && owner.IsPrevention() && NCPDyaCrimeEvents.IsPlayer(target)
    && target.IsActive() && DVRCF.GetBool(owner.GetGame(), "NCPDya", "legalizeCombatantAttacks") {
    let officerAttitude = owner.GetAttitudeAgent();
    let playerAttitude = target.GetAttitudeAgent();
    return IsDefined(officerAttitude) && IsDefined(playerAttitude)
      && Equals(officerAttitude.GetAttitudeTowards(playerAttitude), EAIAttitude.AIA_Hostile);
  }
  return wrappedMethod(owner, target);
}

@wrapMethod(ReactionManagerComponent)
private final func TriggerReactionBehaviorForCrowd(target: ref<GameObject>, reaction: gamedataOutput, initAnimInWorkspot: Bool, opt sourcePosition: Vector4) -> Void {
  let responder = this.GetOwnerPuppet();
  if IsDefined(responder) && !responder.IsPrevention()
    && (responder.IsCrowd() || responder.IsCharacterCivilian())
    && NCPDyaCrimeEvents.IsPlayer(target)
    && DVRCF.GetBool(responder.GetGame(), "NCPDya", "legalizeCombatantAttacks") {
    return;
  }
  wrappedMethod(target, reaction, initAnimInWorkspot, sourcePosition);
}

@wrapMethod(ReactionManagerComponent)
private final func TriggerReactionBehaviorForCrowd(stimEvent: ref<StimuliEvent>, reaction: gamedataOutput, dontPlayStartUpAnimation: Bool, opt skipInitialAnimation: Bool) -> Void {
  let responder = this.GetOwnerPuppet();
  if IsDefined(responder) && !responder.IsPrevention()
    && (responder.IsCrowd() || responder.IsCharacterCivilian())
    && IsDefined(stimEvent) && NCPDyaCrimeEvents.IsPlayer(stimEvent.sourceObject)
    && DVRCF.GetBool(responder.GetGame(), "NCPDya", "legalizeCombatantAttacks") {
    return;
  }
  wrappedMethod(stimEvent, reaction, dontPlayStartUpAnimation, skipInitialAnimation);
}
