module NCPDya.Core

import RedscriptConfigFramework.*

@wrapMethod(PreventionSystem)
private func IsSavingLocked() -> Bool {
  let locked = wrappedMethod();
  if !locked || !DVRCF.GetBool(this.GetGameInstance(), "NCPDya", "allowSaveWhileWanted") {
    return locked;
  }
  let player = this.GetPlayer();
  if !IsDefined(player) || player.IsInCombat() || !this.IsSystemEnabled() || this.IsSystemLocked() {
    return locked;
  }
  return !this.IsChasingPlayer();
}

@wrapMethod(LiftControllerPS)
public const func IsPlayerAuthorized() -> Bool {
  let authorized = wrappedMethod();
  let gi = this.GetGameInstance();
  if authorized || !DVRCF.GetBool(gi, "NCPDya", "allowElevatorsWhileWanted")
    || !PreventionSystem.IsChasingPlayer(gi) {
    return authorized;
  }

  let player = this.GetPlayerMainObject() as PlayerPuppet;
  if !IsDefined(player) || player.IsInCombat() {
    return false;
  }
  let prevention = player.GetPreventionSystem();
  if !IsDefined(prevention) || !prevention.IsSystemEnabled() || prevention.IsSystemLocked() {
    return false;
  }

  // ScriptableDeviceComponentPS.IsPlayerAuthorized uses this same check.
  // Lift.GetActions still gates power, movement and individual floors.
  return this.IsUserAuthorized(player.GetEntityID());
}
