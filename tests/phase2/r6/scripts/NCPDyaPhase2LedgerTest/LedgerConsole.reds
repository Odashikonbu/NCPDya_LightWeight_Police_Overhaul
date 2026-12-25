module NCPDya.Phase2LedgerTest

import NCPDya.Core.*

@addMethod(PlayerPuppet)
public func NCPDyaTestRead(district: Int32) -> String {
  let ledger = NCPDyaFineLedger.GetInstance(this.GetGame());
  if !IsDefined(ledger) {
    return "ledger missing";
  }
  let balance: Int32;
  let status = ledger.ReadBalance(IntEnum<NCPDyaDistrict>(district), balance);
  let current = NCPDyaDistrictResolver.Current(this.GetGame());
  return "district=" + IntToString(district) + " current=" + IntToString(EnumInt(current))
    + " status=" + IntToString(EnumInt(status)) + " balance=" + IntToString(balance);
}

@addMethod(PlayerPuppet)
public func NCPDyaTestAdd(district: Int32, amount: Int32) -> String {
  let ledger = NCPDyaFineLedger.GetInstance(this.GetGame());
  if !IsDefined(ledger) {
    return "ledger missing";
  }
  let applied: Int32;
  let status = ledger.AddFine(IntEnum<NCPDyaDistrict>(district), amount, applied);
  return "status=" + IntToString(EnumInt(status)) + " applied=" + IntToString(applied);
}

@addMethod(PlayerPuppet)
public func NCPDyaTestDeduct(district: Int32, amount: Int32) -> Int32 {
  let ledger = NCPDyaFineLedger.GetInstance(this.GetGame());
  return IsDefined(ledger) ? EnumInt(ledger.Deduct(IntEnum<NCPDyaDistrict>(district), amount)) : 0;
}

@addMethod(PlayerPuppet)
public func NCPDyaTestQuoteReplay(district: Int32, amount: Int32) -> String {
  let ledger = NCPDyaFineLedger.GetInstance(this.GetGame());
  if !IsDefined(ledger) {
    return "ledger missing";
  }
  let quote: NCPDyaFineQuote;
  let status = ledger.Quote(IntEnum<NCPDyaDistrict>(district), quote);
  if NotEquals(status, NCPDyaLedgerStatus.Ok) {
    return "quote=" + IntToString(EnumInt(status));
  }
  let first = ledger.CommitDebit(quote, amount);
  let repeated = ledger.CommitDebit(quote, amount);
  return "first=" + IntToString(EnumInt(first)) + " repeated=" + IntToString(EnumInt(repeated));
}
