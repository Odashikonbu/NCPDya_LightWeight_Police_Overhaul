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

public enum NCPDyaPaymentStatus {
  Unavailable = 0,
  Paid = 1,
  NothingDue = 2,
  InsufficientFunds = 3,
  Failed = 4,
  ReviewRequired = 5
}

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
  private let m_paymentBusy: Bool;
  private let m_paymentBlocked: Bool;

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
    this.m_paymentBlocked = false;
  }

  public func ReadBalance(district: NCPDyaDistrict, out balance: Int32) -> NCPDyaLedgerStatus {
    balance = 0;
    if !IsDefined(this.m_session) || this.m_paymentBusy || !IsDefined(GetPlayer(this.GetGameInstance())) {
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

  public func CanPay() -> Bool {
    return IsDefined(this.m_session) && !this.m_paymentBusy && !this.m_paymentBlocked;
  }

  public func PayFines(allDistricts: Bool, district: NCPDyaDistrict) -> NCPDyaPaymentStatus {
    if this.m_paymentBlocked {
      return NCPDyaPaymentStatus.ReviewRequired;
    }
    if !this.CanPay() {
      return NCPDyaPaymentStatus.Unavailable;
    }
    let gi = this.GetGameInstance();
    let player = GetPlayer(gi);
    let transactions = GameInstance.GetTransactionSystem(gi);
    if !IsDefined(player) || !IsDefined(transactions) {
      return NCPDyaPaymentStatus.Unavailable;
    }

    let targets: array<NCPDyaDistrict>;
    if allDistricts {
      ArrayPush(targets, NCPDyaDistrict.Watson);
      ArrayPush(targets, NCPDyaDistrict.Westbrook);
      ArrayPush(targets, NCPDyaDistrict.CityCenter);
      ArrayPush(targets, NCPDyaDistrict.Heywood);
      ArrayPush(targets, NCPDyaDistrict.SantoDomingo);
      ArrayPush(targets, NCPDyaDistrict.Pacifica);
    } else {
      ArrayPush(targets, district);
    }
    let total: Int64;
    for target in targets {
      let balance: Int32;
      if NotEquals(this.ReadBalance(target, balance), NCPDyaLedgerStatus.Ok) {
        return NCPDyaPaymentStatus.Unavailable;
      }
      total += Cast<Int64>(balance);
    }
    if total <= 0l {
      return NCPDyaPaymentStatus.NothingDue;
    }

    this.m_paymentBusy = true;
    let result = this.PayValidated(player, transactions, targets, total);
    this.m_paymentBusy = false;
    return result;
  }

  // The lock also blocks reentrant ledger writes from inventory callbacks.
  private func PayValidated(player: ref<PlayerPuppet>, transactions: ref<TransactionSystem>, targets: array<NCPDyaDistrict>, total: Int64) -> NCPDyaPaymentStatus {
    let session = this.m_session;
    let currency = MarketSystem.Money();
    let cash = transactions.GetItemQuantity(player, currency);
    if Cast<Int64>(cash) < total {
      return NCPDyaPaymentStatus.InsufficientFunds;
    }
    let amount = Cast<Int32>(total);
    let removed = transactions.RemoveItem(player, currency, amount);
    let after = transactions.GetItemQuantity(player, currency);
    if NotEquals(session, this.m_session) || NotEquals(player, GetPlayer(this.GetGameInstance())) {
      this.m_paymentBlocked = true;
      return NCPDyaPaymentStatus.ReviewRequired;
    }
    if removed && after == cash - amount {
      // All selected rows were validated before the charge. No engine calls
      // are made between these writes, so a batch is committed together.
      for district in targets {
        this.SetStoredBalance(district, 0);
      }
      return NCPDyaPaymentStatus.Paid;
    }
    if !removed && after == cash {
      return NCPDyaPaymentStatus.Failed;
    }

    // Compensate only a bounded, observed debit. An ambiguous result freezes
    // further portal charges for this session instead of retrying a payment.
    if after >= cash - amount && after < cash {
      let refunded = transactions.GiveItem(player, currency, cash - after);
      if refunded && transactions.GetItemQuantity(player, currency) == cash {
        return NCPDyaPaymentStatus.Failed;
      }
    }
    this.m_paymentBlocked = true;
    return NCPDyaPaymentStatus.ReviewRequired;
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
