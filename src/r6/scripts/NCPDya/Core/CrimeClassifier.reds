module NCPDya.Core

import RedscriptConfigFramework.*

public enum NCPDyaVictimKind {
  Unknown = 0,
  Civilian = 1,
  Gang = 2,
  CorporateCombatant = 3,
  Police = 4,
  Other = 5
}

public struct NCPDyaVictimInfo {
  public let kind: NCPDyaVictimKind;
  public let hasAffiliation: Bool;
  public let affiliation: gamedataAffiliation;
  public let combatant: Bool;
  public let protectedSubject: Bool;
}

public abstract class NCPDyaCrimeClassifier {
  public static func Classify(victim: ref<NPCPuppet>) -> NCPDyaVictimInfo {
    let info: NCPDyaVictimInfo;
    if !IsDefined(victim) {
      return info;
    }
    let record = victim.GetRecord();
    if IsDefined(record) {
      let affiliation = record.Affiliation();
      if IsDefined(affiliation) {
        info.hasAffiliation = true;
        info.affiliation = affiliation.Type();
      }
    }

    info.protectedSubject = NCPDyaCrimeClassifier.IsProtectedByRole(victim)
      || NPCManager.HasTag(victim.GetRecordID(), n"TriggerPrevention");

    if victim.IsPrevention() || victim.IsCharacterPolice()
      || info.hasAffiliation && Equals(info.affiliation, gamedataAffiliation.NCPD) {
      info.kind = NCPDyaVictimKind.Police;
      return info;
    }
    if victim.IsCharacterCivilian() || victim.IsCrowd() || victim.IsVendor()
      || victim.IsCharacterChildren()
      || info.hasAffiliation && Equals(info.affiliation, gamedataAffiliation.Civilian) {
      info.kind = NCPDyaVictimKind.Civilian;
      return info;
    }
    if victim.IsCharacterGanger() {
      info.kind = NCPDyaVictimKind.Gang;
      info.combatant = true;
      return info;
    }
    let reaction = victim.GetStimReactionComponent();
    if !IsDefined(record) || !IsDefined(reaction) {
      return info;
    }
    let preset = reaction.GetReactionPreset();
    if !IsDefined(preset) {
      return info;
    }

    let kind = preset.Type();
    switch kind {
      case gamedataReactionPresetType.Police_Aggressive:
      case gamedataReactionPresetType.Police_Passive:
        info.kind = NCPDyaVictimKind.Police;
        return info;
      case gamedataReactionPresetType.Civilian_Grabbable:
      case gamedataReactionPresetType.Civilian_Guard:
      case gamedataReactionPresetType.Civilian_Neutral:
      case gamedataReactionPresetType.Civilian_NoReaction:
      case gamedataReactionPresetType.Civilian_Passive:
      case gamedataReactionPresetType.InVehicle_Civilian:
      case gamedataReactionPresetType.Lore_Civilian:
      case gamedataReactionPresetType.Sleep_Civilian:
      case gamedataReactionPresetType.Child:
        info.kind = NCPDyaVictimKind.Civilian;
        return info;
      case gamedataReactionPresetType.Ganger_Aggressive:
      case gamedataReactionPresetType.Ganger_Passive:
        info.kind = NCPDyaVictimKind.Gang;
        info.combatant = true;
        return info;
      case gamedataReactionPresetType.Corpo_Aggressive:
        info.kind = NCPDyaVictimKind.CorporateCombatant;
        info.combatant = true;
        return info;
      case gamedataReactionPresetType.Corpo_Passive:
        if IsDefined(GameObject.GetActiveWeapon(victim)) {
          info.kind = NCPDyaVictimKind.CorporateCombatant;
          info.combatant = true;
          return info;
        }
        break;
      case gamedataReactionPresetType.Mechanical_Aggressive:
      case gamedataReactionPresetType.Mechanical_Passive:
        info.combatant = true;
        break;
      case gamedataReactionPresetType.InVehicle_Aggressive:
      case gamedataReactionPresetType.Lore_Aggressive:
      case gamedataReactionPresetType.Sleep_Aggressive:
        info.combatant = IsDefined(GameObject.GetActiveWeapon(victim));
        break;
    }
    info.kind = NCPDyaVictimKind.Other;
    return info;
  }

  public static func IsExempt(victim: ref<NPCPuppet>) -> Bool {
    if !IsDefined(victim) || !DVRCF.GetBool(victim.GetGame(), "NCPDya", "legalizeCombatantAttacks") {
      return false;
    }
    let info = NCPDyaCrimeClassifier.Classify(victim);
    if Equals(info.kind, NCPDyaVictimKind.Police) || Equals(info.kind, NCPDyaVictimKind.Civilian) {
      return false;
    }
    if victim.IsCharacterGanger() || victim.IsEnemy() {
      return true;
    }
    return info.combatant && !info.protectedSubject;
  }

  private static func IsProtectedByRole(victim: ref<NPCPuppet>) -> Bool {
    return victim.IsQuest() || victim.IsBoss() || victim.IsCharacterChildren()
      || ScriptedPuppet.IsPlayerCompanion(victim);
  }
}
