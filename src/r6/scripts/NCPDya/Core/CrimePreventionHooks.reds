module NCPDya.Core

import RedscriptConfigFramework.*

@wrapMethod(DamageSystem)
private final func SendDamageRequestToPreventionSystem(hit: ref<gameHitEvent>) -> Void {
  if IsDefined(hit) && IsDefined(hit.attackData) && NCPDyaCrimeEvents.IsPlayer(hit.attackData.GetInstigator()) {
    let victim = hit.target as NPCPuppet;
    if NCPDyaCrimeClassifier.IsExempt(victim)
      && IsDefined(NCPDyaCrimeEvents.State(victim, true)) {
      return;
    }
  }
  wrappedMethod(hit);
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
  // A mixed dealer pool does not establish that the player caused this outcome.
  if ArraySize(Deref(damageDealers)) == 1 && NCPDyaCrimeEvents.IsPlayer(Deref(damageDealers)[0]) {
    let victim = this as NPCPuppet;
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
      if NCPDyaCrimeClassifier.IsExempt(victim) {
        return;
      }
    }
  }
  wrappedMethod(damageDealers);
}

@wrapMethod(ReactionManagerComponent)
private final const func ShouldPreventionReact(stimEvent: ref<StimuliEvent>) -> Bool {
  if IsDefined(stimEvent) && StimFilters.IsIllegalAction(stimEvent.GetStimType()) {
    let evidence = stimEvent.stimInvestigateData;
    let victim = evidence.victimEntity as NPCPuppet;
    let culprit = evidence.attackInstigator as GameObject;
    // The vanilla downed-body IllegalAction comes from the player's broadcaster.
    if !IsDefined(evidence.attackInstigator) && Equals(stimEvent.GetStimType(), gamedataStimType.IllegalAction) {
      culprit = stimEvent.sourceObject;
    }
    if NCPDyaCrimeEvents.IsPlayer(culprit) && IsDefined(stimEvent.sourceObject)
      && !this.GetOwner().IsTargetTresspassingMyZone(stimEvent.sourceObject)
      && NCPDyaCrimeClassifier.IsExempt(victim)
      && IsDefined(NCPDyaCrimeEvents.State(victim, true)) {
      return false;
    }
  }
  return wrappedMethod(stimEvent);
}
