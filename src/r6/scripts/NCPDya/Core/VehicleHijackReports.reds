module NCPDya.Core

@wrapMethod(StimBroadcasterComponent)
public final func SendDrirectStimuliToTarget(contextOwner: wref<GameObject>, gdStimType: gamedataStimType, target: ref<GameObject>, opt investigateData: stimInvestigateData, opt delay: Float, opt purelyDirect: Bool, opt propagationChange: Bool) -> Void {
  if Equals(gdStimType, gamedataStimType.HijackVehicle)
    && NCPDyaCrimeEvents.IsPlayer(contextOwner) && NCPDyaCrimeEvents.IsPlayer(this.GetOwner()) {
    let occupant = target as NPCPuppet;
    if IsDefined(occupant) {
      let gi = occupant.GetGame();
      let mounted = GameInstance.GetMountingFacility(gi).GetMountingInfoSingleWithObjects(occupant);
      let reports = NCPDyaWitnessReports.Get();
      if IsDefined(reports) && EntityID.IsDefined(mounted.parentId) {
        reports.ReportHijack(gi, mounted.parentId, contextOwner, occupant, "direct-stimulus");
      }
    }
  }
  wrappedMethod(contextOwner, gdStimType, target, investigateData, delay, purelyDirect, propagationChange);
}

@wrapMethod(VehicleObject)
protected cb func OnMountingEvent(evt: ref<MountingEvent>) -> Bool {
  if IsDefined(evt) && IsDefined(evt.request) && IsDefined(evt.request.mountData) {
    let options = evt.request.mountData.mountEventOptions;
    if IsDefined(options) && options.alive && EntityID.IsDefined(options.entityID)
      && VehicleComponent.IsDriverSlot(evt.request.lowLevelMountingInfo.slotId.id) {
      let gi = this.GetGame();
      let player = GameInstance.FindEntityByID(gi, evt.request.lowLevelMountingInfo.childId) as GameObject;
      let occupant = GameInstance.FindEntityByID(gi, options.entityID) as NPCPuppet;
      let reports = NCPDyaWitnessReports.Get();
      if NCPDyaCrimeEvents.IsPlayer(player) && IsDefined(occupant) && IsDefined(reports) {
        reports.ReportHijack(gi, this.GetEntityID(), player, occupant, "mount-displaced");
      }
    }
  }
  return wrappedMethod(evt);
}
