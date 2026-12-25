module NCPDya.Core

import RedscriptConfigFramework.*

// These observations are independent. Neither temporal adjacency nor a
// matching district establishes that a request belongs to a particular theft.
@wrapMethod(VehicleObject)
private final func StealVehicle(thief: wref<GameObject>) -> Void {
  let gi = this.GetGame();
  if IsDefined(thief) && thief.IsPlayer() && DVRCF.GetBool(gi, "NCPDya", "debugLog") {
    let district = NCPDyaDistrictResolver.Current(gi);
    FTLog("[NCPDya/VehicleTheft] vanilla theft vehicle="
      + EntityID.ToDebugString(this.GetEntityID())
      + " originPlayerDistrict=" + IntToString(EnumInt(district)));
  }
  wrappedMethod(thief);
}

@wrapMethod(PreventionSystem)
protected final func OnVehicleStolenRequest(request: ref<PreventionVehicleStolenRequest>) -> Void {
  let gi = this.GetGameInstance();
  if !IsDefined(request) || !DVRCF.GetBool(gi, "NCPDya", "debugLog") {
    wrappedMethod(request);
    return;
  }

  let affiliation = request.vehicleAffiliation;
  let inputAllowed = this.CanPreventionReactToInput();
  let chasing = this.IsChasingPlayer();
  let before = EnumInt(this.GetHeatStage());
  let district = NCPDyaDistrictResolver.Current(gi);
  wrappedMethod(request);
  FTLog("[NCPDya/VehicleTheft] dedicated request affiliation=" + IntToString(EnumInt(affiliation))
    + " inputAllowed=" + (inputAllowed ? "true" : "false")
    + " chasingBefore=" + (chasing ? "true" : "false")
    + " heatBefore=" + IntToString(before)
    + " heatAfter=" + IntToString(EnumInt(this.GetHeatStage()))
    + " receiptPlayerDistrict=" + IntToString(EnumInt(district)));
}
