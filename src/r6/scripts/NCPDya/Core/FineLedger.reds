module NCPDya.Core

import RedscriptConfigFramework.*

public enum NCPDyaLedgerStatus {
  Unavailable = 0,
  Ok = 1,
  OutsideJurisdiction = 2,
  UnknownDistrict = 3,
  Disabled = 4,
  InvalidAmount = 5,
  AtCap = 6,
  InsufficientBalance = 7,
  StaleQuote = 8,
  InvalidBalance = 9
}

public class NCPDyaLedgerSession extends IScriptable {}

public struct NCPDyaFineQuote {
  public let district: NCPDyaDistrict;
  public let balance: Int32;
  public let session: wref<NCPDyaLedgerSession>;
}

public class NCPDyaFineLedger extends ScriptableSystem {
  // Keep the field names and their district meanings stable across save versions.
  private persistent let m_watson: Int32;
  private persistent let m_westbrook: Int32;
  private persistent let m_cityCenter: Int32;
  private persistent let m_heywood: Int32;
  private persistent let m_santoDomingo: Int32;
  private persistent let m_pacifica: Int32;
  private let m_session: ref<NCPDyaLedgerSession>;

  public static func GetInstance(gi: GameInstance) -> ref<NCPDyaFineLedger> {
    let systems = GameInstance.GetScriptableSystemsContainer(gi);
    return IsDefined(systems) ? systems.Get(NameOf<NCPDyaFineLedger>()) as NCPDyaFineLedger : null;
  }

  private func OnAttach() -> Void {
    this.EndSession();
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.EndSession();
  }

  private func OnDetach() -> Void {
    this.EndSession();
  }

  public func BeginSession() -> Void {
    if !IsDefined(this.m_session) {
      this.m_session = new NCPDyaLedgerSession();
    }
  }

  public func EndSession() -> Void {
    this.m_session = null;
  }

  public func ReadBalance(district: NCPDyaDistrict, out balance: Int32) -> NCPDyaLedgerStatus {
    balance = 0;
    if !IsDefined(this.m_session) || !IsDefined(GetPlayer(this.GetGameInstance())) {
      return NCPDyaLedgerStatus.Unavailable;
    }
    if !NCPDyaDistrictResolver.IsInJurisdiction(district) {
      return Equals(district, NCPDyaDistrict.Badlands) || Equals(district, NCPDyaDistrict.Dogtown)
        ? NCPDyaLedgerStatus.OutsideJurisdiction
        : NCPDyaLedgerStatus.UnknownDistrict;
    }
    let stored = this.GetStoredBalance(district);
    if stored < 0 {
      return NCPDyaLedgerStatus.InvalidBalance;
    }
    balance = stored;
    return NCPDyaLedgerStatus.Ok;
  }

  public func AddFine(district: NCPDyaDistrict, amount: Int32, out applied: Int32) -> NCPDyaLedgerStatus {
    applied = 0;
    let balance: Int32;
    let status = this.ReadBalance(district, balance);
    if !Equals(status, NCPDyaLedgerStatus.Ok) {
      return status;
    }
    if amount <= 0 {
      return NCPDyaLedgerStatus.InvalidAmount;
    }

    let gi = this.GetGameInstance();
    if !DVRCF.GetBool(gi, "NCPDya", "districtFinesEnabled") {
      return NCPDyaLedgerStatus.Disabled;
    }
    let cap = DVRCF.GetInt(gi, "NCPDya", "districtFineCap");
    if cap < 1 || cap > 100000 {
      return NCPDyaLedgerStatus.Unavailable;
    }
    if balance >= cap {
      return NCPDyaLedgerStatus.AtCap;
    }

    // Compute the headroom before adding, even for an Int32-max request.
    applied = Min(amount, cap - balance);
    this.SetStoredBalance(district, balance + applied);
    return NCPDyaLedgerStatus.Ok;
  }

  public func Deduct(district: NCPDyaDistrict, amount: Int32) -> NCPDyaLedgerStatus {
    let balance: Int32;
    let status = this.ReadBalance(district, balance);
    if !Equals(status, NCPDyaLedgerStatus.Ok) {
      return status;
    }
    return this.DeductFromBalance(district, balance, amount);
  }

  public func Quote(district: NCPDyaDistrict, out quote: NCPDyaFineQuote) -> NCPDyaLedgerStatus {
    quote.district = district;
    quote.session = null;
    let balance: Int32;
    let status = this.ReadBalance(district, balance);
    quote.balance = balance;
    if Equals(status, NCPDyaLedgerStatus.Ok) {
      quote.session = this.m_session;
    }
    return status;
  }

  // Callers own any payment transaction. This operation only commits the ledger debit.
  public func CommitDebit(quote: NCPDyaFineQuote, amount: Int32) -> NCPDyaLedgerStatus {
    let balance: Int32;
    let status = this.ReadBalance(quote.district, balance);
    if !Equals(status, NCPDyaLedgerStatus.Ok) {
      return status;
    }
    let session: wref<NCPDyaLedgerSession> = this.m_session;
    if !IsDefined(quote.session) || NotEquals(quote.session, session) || quote.balance != balance {
      return NCPDyaLedgerStatus.StaleQuote;
    }
    return this.DeductFromBalance(quote.district, balance, amount);
  }

  private func DeductFromBalance(district: NCPDyaDistrict, balance: Int32, amount: Int32) -> NCPDyaLedgerStatus {
    if amount <= 0 {
      return NCPDyaLedgerStatus.InvalidAmount;
    }
    if amount > balance {
      return NCPDyaLedgerStatus.InsufficientBalance;
    }
    this.SetStoredBalance(district, balance - amount);
    return NCPDyaLedgerStatus.Ok;
  }

  private func GetStoredBalance(district: NCPDyaDistrict) -> Int32 {
    switch district {
      case NCPDyaDistrict.Watson:
        return this.m_watson;
      case NCPDyaDistrict.Westbrook:
        return this.m_westbrook;
      case NCPDyaDistrict.CityCenter:
        return this.m_cityCenter;
      case NCPDyaDistrict.Heywood:
        return this.m_heywood;
      case NCPDyaDistrict.SantoDomingo:
        return this.m_santoDomingo;
      case NCPDyaDistrict.Pacifica:
        return this.m_pacifica;
      default:
        return 0;
    }
  }

  private func SetStoredBalance(district: NCPDyaDistrict, balance: Int32) -> Void {
    switch district {
      case NCPDyaDistrict.Watson:
        this.m_watson = balance;
        break;
      case NCPDyaDistrict.Westbrook:
        this.m_westbrook = balance;
        break;
      case NCPDyaDistrict.CityCenter:
        this.m_cityCenter = balance;
        break;
      case NCPDyaDistrict.Heywood:
        this.m_heywood = balance;
        break;
      case NCPDyaDistrict.SantoDomingo:
        this.m_santoDomingo = balance;
        break;
      case NCPDyaDistrict.Pacifica:
        this.m_pacifica = balance;
        break;
    }
  }
}

// The observer holds no ledger references or persisted data between callbacks.
public class NCPDyaFineLedgerLifecycle extends ScriptableService {
  private cb func OnLoad() -> Void {
    let callbacks = GameInstance.GetCallbackSystem();
    callbacks.RegisterCallback(n"Session/Ready", this, n"OnReady");
    callbacks.RegisterCallback(n"Session/BeforeEnd", this, n"OnBeforeEnd");
  }

  private cb func OnReady(event: ref<GameSessionEvent>) -> Void {
    let gi = GetGameInstance();
    if event.IsPreGame() || !IsDefined(GetPlayer(gi)) {
      return;
    }
    let ledger = NCPDyaFineLedger.GetInstance(gi);
    if IsDefined(ledger) {
      ledger.BeginSession();
    }
  }

  private cb func OnBeforeEnd(event: ref<GameSessionEvent>) -> Void {
    let ledger = NCPDyaFineLedger.GetInstance(GetGameInstance());
    if IsDefined(ledger) {
      ledger.EndSession();
    }
  }
}
