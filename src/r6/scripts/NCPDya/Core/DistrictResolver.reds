module NCPDya.Core

public enum NCPDyaDistrict {
  Unresolved = 0,
  Watson = 1,
  Westbrook = 2,
  CityCenter = 3,
  Heywood = 4,
  SantoDomingo = 5,
  Pacifica = 6,
  Badlands = 7,
  Dogtown = 8
}

public abstract class NCPDyaDistrictResolver {
  public static func Current(gi: GameInstance) -> NCPDyaDistrict {
    let player = GetPlayer(gi);
    if !IsDefined(player) {
      return NCPDyaDistrict.Unresolved;
    }
    let prevention = player.GetPreventionSystem();
    if !IsDefined(prevention) {
      return NCPDyaDistrict.Unresolved;
    }
    let district = prevention.GetCurrentDistrict();
    if !IsDefined(district) {
      return NCPDyaDistrict.Unresolved;
    }
    return NCPDyaDistrictResolver.ResolveRecord(district.GetDistrictRecord());
  }

  public static func ResolveRecord(record: ref<District_Record>) -> NCPDyaDistrict {
    let visited: array<TweakDBID>;
    let major = NCPDyaDistrict.Unresolved;
    let excluded = NCPDyaDistrict.Unresolved;
    while IsDefined(record) {
      let id = record.GetID();
      if !TDBID.IsValid(id) || ArraySize(visited) >= 16 || ArrayContains(visited, id) {
        return NCPDyaDistrict.Unresolved;
      }
      ArrayPush(visited, id);
      let candidate = NCPDyaDistrictResolver.Classify(record.Type());
      if !Equals(candidate, NCPDyaDistrict.Unresolved) {
        if !NCPDyaDistrictResolver.IsInJurisdiction(candidate) {
          if Equals(excluded, NCPDyaDistrict.Unresolved) {
            excluded = candidate;
          }
        } else {
          if Equals(major, NCPDyaDistrict.Unresolved) {
            major = candidate;
          }
        }
      }
      record = record.ParentDistrictHandle();
    }

    // Excluded territory can have a city district higher in the hierarchy.
    return Equals(excluded, NCPDyaDistrict.Unresolved) ? major : excluded;
  }

  public static func IsInJurisdiction(district: NCPDyaDistrict) -> Bool {
    switch district {
      case NCPDyaDistrict.Watson:
      case NCPDyaDistrict.Westbrook:
      case NCPDyaDistrict.CityCenter:
      case NCPDyaDistrict.Heywood:
      case NCPDyaDistrict.SantoDomingo:
      case NCPDyaDistrict.Pacifica:
        return true;
      default:
        return false;
    }
  }

  private static func Classify(kind: gamedataDistrict) -> NCPDyaDistrict {
    switch kind {
      case gamedataDistrict.Watson:
        return NCPDyaDistrict.Watson;
      case gamedataDistrict.Westbrook:
        return NCPDyaDistrict.Westbrook;
      case gamedataDistrict.CityCenter:
        return NCPDyaDistrict.CityCenter;
      case gamedataDistrict.Heywood:
        return NCPDyaDistrict.Heywood;
      case gamedataDistrict.SantoDomingo:
        return NCPDyaDistrict.SantoDomingo;
      case gamedataDistrict.Pacifica:
        return NCPDyaDistrict.Pacifica;
      case gamedataDistrict.Badlands:
        return NCPDyaDistrict.Badlands;
      case gamedataDistrict.Dogtown:
        return NCPDyaDistrict.Dogtown;
      default:
        return NCPDyaDistrict.Unresolved;
    }
  }
}
