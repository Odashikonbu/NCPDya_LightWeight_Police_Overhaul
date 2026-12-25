module NCPDya.Core

import RedscriptConfigFramework.*

@addField(PreventionSystem)
private let m_ncpdyaRediscoveryStarting: Bool;

@addMethod(PreventionSystem)
public final func NCPDyaTryRediscovery(officer: ref<NPCPuppet>) -> Void {
  if !IsDefined(officer) || this.m_ncpdyaRediscoveryStarting
    || NotEquals(this.GetHeatStage(), EPreventionHeatStage.Heat_0) || this.IsChasingPlayer()
    || !this.CanPreventionReactToInput() {
    return;
  }

  let gi = this.GetGameInstance();
  if !DVRCF.GetBool(gi, "NCPDya", "districtFinesEnabled")
    || !DVRCF.GetBool(gi, "NCPDya", "policeRecognitionEnabled") {
    return;
  }
  if !officer.IsActive() || !officer.IsPrevention() || officer.IsQuest()
    || officer.IsBoss() || ScriptedPuppet.IsPlayerCompanion(officer)
    || NPCManager.HasTag(officer.GetRecordID(), n"TriggerPrevention") {
    return;
  }
  let record = officer.GetRecord();
  if !IsDefined(record) {
    return;
  }
  let affiliation = record.Affiliation();
  if !IsDefined(affiliation) || NotEquals(affiliation.Type(), gamedataAffiliation.NCPD) {
    return;
  }

  let district = NCPDyaDistrictResolver.Current(gi);
  if !NCPDyaDistrictResolver.IsInJurisdiction(district) {
    return;
  }
  let ledger = NCPDyaFineLedger.GetInstance(gi);
  let balance: Int32;
  if !IsDefined(ledger) || NotEquals(ledger.ReadBalance(district, balance), NCPDyaLedgerStatus.Ok)
    || balance <= 0 {
    return;
  }

  // This single entry point is where the withdrawal phase can veto rediscovery.
  // Dispatch synchronously so simultaneous visibility events cannot queue duplicate starts.
  let request = new PreventionCombatStartedRequest();
  request.requester = officer;
  request.requesterPosition = officer.GetWorldPosition();
  this.m_ncpdyaRediscoveryStarting = true;
  this.OnCombatStartedRequest(request);
  this.m_ncpdyaRediscoveryStarting = false;
  if NotEquals(this.GetHeatStage(), EPreventionHeatStage.Heat_0) {
    // The original visibility event ran at Heat_0 and skipped viewer registration.
    PreventionSystem.RegisterAsViewerToPreventionSystem(gi, officer);
    if DVRCF.GetBool(gi, "NCPDya", "debugLog") {
      FTLog("[NCPDya/Rediscovery] district=" + IntToString(EnumInt(district))
        + " heat=" + IntToString(EnumInt(this.GetHeatStage())));
    }
  }
}

@wrapMethod(ReactionManagerComponent)
protected cb func OnSenseVisibilityEvent(evt: ref<SenseVisibilityEvent>) -> Bool {
  let handled = wrappedMethod(evt);
  if !IsDefined(evt) || !evt.isVisible || !IsDefined(evt.target) || !evt.target.IsPlayer() {
    return handled;
  }
  let officer = this.GetOwner() as NPCPuppet;
  if IsDefined(officer) && officer.IsPrevention() {
    let prevention = officer.GetPreventionSystem();
    if IsDefined(prevention) {
      prevention.NCPDyaTryRediscovery(officer);
    }
  }
  return handled;
}
