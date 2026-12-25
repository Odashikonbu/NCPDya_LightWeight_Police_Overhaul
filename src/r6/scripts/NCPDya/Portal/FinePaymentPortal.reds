module NCPDya.Portal

import BrowserExtension.Classes.*
import BrowserExtension.DataStructures.*
import Codeware.Localization.*
import NCPDya.Core.*

public class NCPDyaPortalPaymentDelay extends DelayCallback {
  public let listener: wref<NCPDyaFinePortalListener>;
  public let page: wref<inkCompoundWidget>;
  public let session: wref<NCPDyaLedgerSession>;
  public let board: wref<IBlackboard>;
  public let header: String;
  public let allDistricts: Bool;
  public let district: NCPDyaDistrict;
  public let timer: DelayID;

  public func Call() -> Void {
    if IsDefined(this.listener) {
      this.listener.FinishPayment(this);
    }
  }

  public func HideGauge(completed: Bool) -> Void {
    let def = GetAllBlackboardDefs().UI_HUDProgressBar;
    if IsDefined(this.board) && Equals(this.board.GetString(def.Header), this.header) {
      this.board.SetFloat(def.Progress, completed ? 1.0 : 0.0, true);
      this.board.SetBool(def.Active, false, true);
    }
  }
}

public class NCPDyaFinePortalListener extends BrowserEventsListener {
  private let m_widthFactor: Float;
  private let m_payment: ref<NCPDyaPortalPaymentDelay>;

  public func Init(logic: ref<BrowserGameController>) -> Void {
    super.Init(logic);
    this.m_siteData.address = "NETdir://ncpdya.fine-payment";
    this.m_siteData.shortName = this.Loc("NCPDya-Portal-Title");
    this.m_siteData.iconAtlasPath = r"base\\ncpdya\\fine_portal\\link.inkatlas";
    this.m_siteData.iconTexturePart = n"link";
  }

  public func GetWebPage(address: String) -> ref<inkCompoundWidget> {
    if NotEquals(address, this.m_siteData.address) || !IsDefined(this.m_deviceObject) {
      return null;
    }
    let root = new inkCanvas();
    let viewport = this.Viewport();
    // INK sizes are virtual units, including on in-world browser screens.
    let scale = MinF(viewport.X / 757.0, viewport.Y / 542.0);
    this.m_widthFactor = ClampF((viewport.X / scale - 32.0) / 725.0, 1.0, 1.85);
    let page = new inkCanvas();
    page.SetSize(725.0 * this.m_widthFactor, 510.0);
    page.SetAnchor(inkEAnchor.Centered);
    page.SetAnchorPoint(0.5, 0.5);
    page.SetScale(new Vector2(scale, scale));
    page.Reparent(root);

    this.Panel(page, 0.0, 0.0, 725.0, 510.0, new HDRColor(0.045, 0.067, 0.074, 1.0));
    let cyan = new HDRColor(0.37, 0.76, 0.85, 1.0);
    let light = new HDRColor(0.78, 0.86, 0.88, 1.0);
    let muted = new HDRColor(0.58, 0.66, 0.68, 1.0);
    this.Picture(page, r"base\\ncpdya\\fine_portal\\shield.inkatlas", n"shield", 12.0, 24.0, 32.0, 40.0);
    this.Label(page, this.Loc("NCPDya-Portal-Agency"), 50.0, 16.0, 175.0, 40.0, 37, cyan, n"Bold");
    this.Label(page, this.Loc("NCPDya-Portal-Motto"), 50.0, 54.0, 230.0, 24.0, 16, muted, n"Regular");
    this.Label(page, this.Loc("NCPDya-Portal-Title"), 310.0, 31.0, 400.0, 35.0, 23, light, n"Bold")
      .SetHorizontalAlignment(textHorizontalAlignment.Right);
    this.Panel(page, 7.0, 79.0, 710.0, 1.0, cyan);
    let bannerX = 7.0 + 99.0 * (1.0 - 1.0 / this.m_widthFactor);
    this.Picture(page, r"base\\ncpdya\\fine_portal\\banner.inkatlas", n"banner", bannerX, 100.0, 198.0, 145.0);
    let greeting = this.Label(page, this.Loc("NCPDya-Portal-Greeting"), 9.0, 250.0, 194.0, 54.0, 17, light, n"Bold");
    let wrapping: textWrappingInfo;
    wrapping.autoWrappingEnabled = true;
    wrapping.wrappingAtPosition = 194.0 * this.m_widthFactor;
    wrapping.wrappingPolicy = textWrappingPolicy.Default;
    greeting.wrappingInfo = wrapping;
    greeting.SetHorizontalAlignment(textHorizontalAlignment.Center);
    this.Panel(page, 217.0, 100.0, 500.0, 35.0, new HDRColor(0.085, 0.20, 0.24, 1.0));
    this.Label(page, this.Loc("NCPDya-Portal-Service"), 224.0, 100.0, 492.0, 35.0, 20, cyan, n"Bold");
    this.Label(page, this.Loc("NCPDya-Portal-District"), 217.0, 136.0, 280.0, 34.0, 18, muted, n"Bold");
    this.Label(page, this.Loc("NCPDya-Portal-Balance"), 490.0, 136.0, 227.0, 34.0, 18, muted, n"Bold")
      .SetHorizontalAlignment(textHorizontalAlignment.Right);
    this.AddLedger(page, light, muted);
    return root;
  }

  public func Uninit() -> Void {
    if IsDefined(this.m_payment) && IsDefined(this.m_deviceObject) {
      GameInstance.GetDelaySystem(this.m_deviceObject.GetGame()).CancelCallback(this.m_payment.timer);
      this.m_payment.HideGauge(false);
      this.m_payment = null;
    }
    super.Uninit();
  }

  private func Viewport() -> Vector2 {
    if IsDefined(this.m_deviceLogicController) {
      let controller = inkWidgetRef.GetController(this.m_deviceLogicController.m_logicControllerRef) as BrowserController;
      if IsDefined(controller) {
        let content = controller.NCPDyaPortalViewportSize();
        // GetWebPage can run before the browser content root has completed layout.
        // Ignore tiny transient dimensions so they cannot shrink the whole portal.
        if content.X > 320.0 && content.Y > 200.0 {
          return content;
        }
      }
      let browserRoot = this.m_deviceLogicController.GetRootCompoundWidget();
      if IsDefined(browserRoot) {
        let size = browserRoot.GetSize();
        if size.X > 320.0 && size.Y > 300.0 {
          let contentSize = new Vector2(size.X, size.Y - 100.0);
          if contentSize.X > 320.0 && contentSize.Y > 200.0 {
            return contentSize;
          }
        }
      }
    }
    // Use the design canvas as the safe fallback. A large assumed viewport would
    // enlarge the page beyond a genuinely small browser surface.
    return new Vector2(757.0, 542.0);
  }

  private func AddLedger(page: ref<inkCanvas>, light: HDRColor, muted: HDRColor) -> Void {
    let first = new inkCanvas();
    let second = new inkCanvas();
    first.SetName(n"NCPDyaFirst");
    second.SetName(n"NCPDyaSecond");
    this.Place(first, page, 0.0, 0.0, 725.0, 437.0);
    this.Place(second, page, 0.0, 0.0, 725.0, 437.0);
    let i = 0;
    while i < 6 {
      let row = i < 4 ? i : i - 4;
      this.AddDistrictRow(i < 4 ? first : second, i + 1, 176.0 + Cast<Float>(row) * 59.0, light);
      i += 1;
    }
    let gold = new HDRColor(0.91, 0.75, 0.40, 1.0);
    this.Panel(page, 7.0, 311.0, 198.0, 1.0, muted);
    this.Label(page, this.Loc("NCPDya-Portal-Total"), 7.0, 321.0, 198.0, 30.0, 18, light, n"Bold");
    this.Label(page, "", 7.0, 354.0, 198.0, 44.0, 25, gold, n"Bold").SetName(n"NCPDyaTotal");
    this.PaymentButton(page, this.Loc("NCPDya-Portal-PayAll"), n"NCPDyaPayAll", n"OnPayAll", 7.0, 403.0, 198.0, 34.0);
    this.Panel(page, 217.0, 412.0, 500.0, 1.0, muted);
    this.NavButton(page, this.Loc("NCPDya-Portal-Previous"), n"NCPDyaPrev", n"OnPrevious", 543.0);
    this.NavButton(page, this.Loc("NCPDya-Portal-Next"), n"NCPDyaNext", n"OnNext", 650.0);
    let indicator = this.Label(page, "", 610.0, 413.0, 38.0, 24.0, 15, light, n"Regular");
    indicator.SetName(n"NCPDyaIndicator");
    indicator.SetHorizontalAlignment(textHorizontalAlignment.Center);
    this.ShowPage(page, false);
    this.Rule(page, 440.0);
    let status = this.Label(page, "", 12.0, 448.0, 701.0, 26.0, 17, muted, n"Regular");
    status.SetName(n"NCPDyaStatus");
    status.SetHorizontalAlignment(textHorizontalAlignment.Center);
    this.Label(page, this.Loc("NCPDya-Portal-Footer"), 12.0, 477.0, 701.0, 24.0, 16, muted, n"Regular")
      .SetHorizontalAlignment(textHorizontalAlignment.Center);
    this.RefreshLedger(page, "");
  }

  private func RefreshLedger(page: ref<inkCompoundWidget>, message: String) -> Void {
    let ledger = NCPDyaFineLedger.GetInstance(this.m_deviceObject.GetGame());
    let canPay = IsDefined(ledger) && ledger.CanPay();
    let available = IsDefined(ledger);
    let total: Int64;
    let i = 1;
    while i <= 6 {
      let rows = page.GetWidget(i <= 4 ? n"NCPDyaFirst" : n"NCPDyaSecond") as inkCompoundWidget;
      let balance: Int32;
      let readable = IsDefined(ledger) && Equals(ledger.ReadBalance(IntEnum<NCPDyaDistrict>(i), balance), NCPDyaLedgerStatus.Ok);
      if readable {
        total += Cast<Int64>(balance);
      } else {
        available = false;
      }
      let amount = rows.GetWidget(StringToName("NCPDyaAmount" + IntToString(i))) as inkText;
      amount.SetText(readable ? this.Amount(Cast<Int64>(balance)) : this.Loc("NCPDya-Portal-UnavailableValue"));
      amount.SetTintColor(readable && balance > 0 ? new HDRColor(0.91, 0.75, 0.40, 1.0) : new HDRColor(0.58, 0.66, 0.68, 1.0));
      this.SetPayEnabled(rows.GetWidget(StringToName("NCPDyaPay" + IntToString(i))), canPay && readable && balance > 0);
      i += 1;
    }
    let totalLabel = page.GetWidget(n"NCPDyaTotal") as inkText;
    totalLabel.SetText(available ? this.Amount(total) : this.Loc("NCPDya-Portal-UnavailableValue"));
    this.SetPayEnabled(page.GetWidget(n"NCPDyaPayAll"), canPay && available && total > 0l);
    let status = page.GetWidget(n"NCPDyaStatus") as inkText;
    if !IsStringValid(message) {
      if !available {
        message = this.Loc("NCPDya-Portal-Unavailable");
      } else {
        if !canPay {
          message = this.Loc("NCPDya-Portal-ReviewRequired");
        }
      }
    }
    status.SetText(message);
  }

  protected cb func OnPayDistrict(evt: ref<inkPointerEvent>) -> Bool {
    if !evt.IsAction(n"click") || !IsDefined(this.m_deviceObject) {
      return false;
    }
    let button = evt.GetCurrentTarget();
    if !IsDefined(button) || !button.IsInteractive() {
      return false;
    }
    let rows = button.GetParentWidget();
    if !IsDefined(rows) {
      return false;
    }
    let page = rows.GetParentWidget() as inkCompoundWidget;
    let i = 1;
    while i <= 6 {
      if Equals(button.GetName(), StringToName("NCPDyaPay" + IntToString(i))) {
        evt.Consume();
        return this.ExecutePayment(page, false, IntEnum<NCPDyaDistrict>(i));
      }
      i += 1;
    }
    return false;
  }

  protected cb func OnPayAll(evt: ref<inkPointerEvent>) -> Bool {
    if !evt.IsAction(n"click") || !IsDefined(this.m_deviceObject) {
      return false;
    }
    let button = evt.GetCurrentTarget();
    if !IsDefined(button) || !button.IsInteractive() {
      return false;
    }
    evt.Consume();
    return this.ExecutePayment(button.GetParentWidget() as inkCompoundWidget, true, NCPDyaDistrict.Unresolved);
  }

  private func ExecutePayment(page: ref<inkCompoundWidget>, allDistricts: Bool, district: NCPDyaDistrict) -> Bool {
    if !IsDefined(page) || IsDefined(this.m_payment) {
      return false;
    }
    let gi = this.m_deviceObject.GetGame();
    let def = GetAllBlackboardDefs().UI_HUDProgressBar;
    let board = GameInstance.GetBlackboardSystem(gi).Get(def);
    let ledger = NCPDyaFineLedger.GetInstance(gi);
    let quote: NCPDyaFineQuote;
    if !IsDefined(board) || board.GetBool(def.Active) || !IsDefined(ledger)
      || NotEquals(ledger.Quote(NCPDyaDistrict.Watson, quote), NCPDyaLedgerStatus.Ok) {
      this.ApplyPayment(page, allDistricts, district);
      return true;
    }

    let pending = new NCPDyaPortalPaymentDelay();
    pending.listener = this;
    pending.page = page;
    pending.session = quote.session;
    pending.board = board;
    pending.header = this.Loc("NCPDya-Portal-Paying");
    pending.allDistricts = allDistricts;
    pending.district = district;
    this.m_payment = pending;
    board.SetVariant(def.MessageType, ToVariant(SimpleMessageType.Money), true);
    board.SetString(def.Header, pending.header, true);
    board.SetString(def.BottomText, "", true);
    board.SetFloat(def.ProgressBump, 0.0, true);
    board.SetFloat(def.Progress, 0.25, true);
    board.SetBool(def.Active, true, true);
    pending.timer = GameInstance.GetDelaySystem(gi).DelayCallback(pending, 0.75, false);
    return true;
  }

  public func FinishPayment(pending: ref<NCPDyaPortalPaymentDelay>) -> Void {
    if NotEquals(pending, this.m_payment) {
      return;
    }
    let paid = false;
    if IsDefined(this.m_deviceObject) && IsDefined(pending.page) && IsDefined(pending.session) {
      let root = pending.page.GetParentWidget();
      let ledger = NCPDyaFineLedger.GetInstance(this.m_deviceObject.GetGame());
      let quote: NCPDyaFineQuote;
      if IsDefined(root) && IsDefined(root.GetParentWidget()) && root.IsVisible()
        && IsDefined(ledger) && Equals(ledger.Quote(NCPDyaDistrict.Watson, quote), NCPDyaLedgerStatus.Ok)
        && Equals(quote.session, pending.session) {
        paid = this.ApplyPayment(pending.page, pending.allDistricts, pending.district);
      }
    }
    pending.HideGauge(paid);
    this.m_payment = null;
  }

  private func ApplyPayment(page: ref<inkCompoundWidget>, allDistricts: Bool, district: NCPDyaDistrict) -> Bool {
    let ledger = NCPDyaFineLedger.GetInstance(this.m_deviceObject.GetGame());
    let result = IsDefined(ledger) ? ledger.PayFines(allDistricts, district) : NCPDyaPaymentStatus.Unavailable;
    this.RefreshLedger(page, this.PaymentMessage(result));
    return Equals(result, NCPDyaPaymentStatus.Paid);
  }

  private func PaymentMessage(result: NCPDyaPaymentStatus) -> String {
    switch result {
      case NCPDyaPaymentStatus.Paid:
        return this.Loc("NCPDya-Portal-Paid");
      case NCPDyaPaymentStatus.NothingDue:
        return this.Loc("NCPDya-Portal-NothingDue");
      case NCPDyaPaymentStatus.InsufficientFunds:
        return this.Loc("NCPDya-Portal-InsufficientFunds");
      case NCPDyaPaymentStatus.Failed:
        return this.Loc("NCPDya-Portal-PaymentFailed");
      case NCPDyaPaymentStatus.ReviewRequired:
        return this.Loc("NCPDya-Portal-ReviewRequired");
      default:
        return this.Loc("NCPDya-Portal-Unavailable");
    }
  }

  private func NavButton(page: ref<inkCanvas>, caption: String, name: CName, callback: CName, x: Float) -> Void {
    let label = this.Label(page, caption, x, 413.0, 67.0, 24.0, 16, new HDRColor(0.37, 0.76, 0.85, 1.0), n"Bold");
    label.SetName(name);
    label.SetHorizontalAlignment(textHorizontalAlignment.Center);
    label.RegisterToCallback(n"OnRelease", this, callback);
  }

  private func ShowPage(page: ref<inkCompoundWidget>, second: Bool) -> Void {
    page.GetWidget(n"NCPDyaFirst").SetVisible(!second);
    page.GetWidget(n"NCPDyaSecond").SetVisible(second);
    let prev = page.GetWidget(n"NCPDyaPrev");
    let next = page.GetWidget(n"NCPDyaNext");
    prev.SetInteractive(second);
    next.SetInteractive(!second);
    prev.SetOpacity(second ? 1.0 : 0.35);
    next.SetOpacity(second ? 0.35 : 1.0);
    let indicator = page.GetWidget(n"NCPDyaIndicator") as inkText;
    indicator.SetText(StrReplaceAll(this.Loc("NCPDya-Portal-Page"), "{0}", second ? "2" : "1"));
  }

  protected cb func OnPrevious(evt: ref<inkPointerEvent>) -> Bool {
    return this.SwitchPage(evt, false);
  }

  protected cb func OnNext(evt: ref<inkPointerEvent>) -> Bool {
    return this.SwitchPage(evt, true);
  }

  private func SwitchPage(evt: ref<inkPointerEvent>, second: Bool) -> Bool {
    if !evt.IsAction(n"click") {
      return false;
    }
    let target = evt.GetCurrentTarget();
    if !IsDefined(target) {
      return false;
    }
    let page = target.GetParentWidget() as inkCompoundWidget;
    if !IsDefined(page) {
      return false;
    }
    this.ShowPage(page, second);
    evt.Consume();
    return true;
  }

  private func AddDistrictRow(page: ref<inkCanvas>, index: Int32, y: Float, light: HDRColor) -> Void {
    this.Panel(page, 217.0, y, 500.0, 1.0, new HDRColor(0.22, 0.29, 0.31, 1.0));
    this.Label(page, this.DistrictName(IntEnum<NCPDyaDistrict>(index)), 217.0, y + 9.0, 265.0, 40.0, 21, light, n"Regular");
    let amount = this.Label(page, "", 490.0, y + 9.0, 153.0, 40.0, 19, light, n"Regular");
    amount.SetName(StringToName("NCPDyaAmount" + IntToString(index)));
    amount.SetHorizontalAlignment(textHorizontalAlignment.Right);
    this.PaymentButton(page, this.Loc("NCPDya-Portal-Pay"), StringToName("NCPDyaPay" + IntToString(index)), n"OnPayDistrict", 653.0, y + 14.0, 64.0, 30.0);
  }

  private func DistrictName(district: NCPDyaDistrict) -> String {
    let kind: gamedataDistrict;
    let fallback: String;
    switch district {
      case NCPDyaDistrict.Watson:
        kind = gamedataDistrict.Watson;
        fallback = "NCPDya-Portal-Watson";
        break;
      case NCPDyaDistrict.Westbrook:
        kind = gamedataDistrict.Westbrook;
        fallback = "NCPDya-Portal-Westbrook";
        break;
      case NCPDyaDistrict.CityCenter:
        kind = gamedataDistrict.CityCenter;
        fallback = "NCPDya-Portal-CityCenter";
        break;
      case NCPDyaDistrict.Heywood:
        kind = gamedataDistrict.Heywood;
        fallback = "NCPDya-Portal-Heywood";
        break;
      case NCPDyaDistrict.SantoDomingo:
        kind = gamedataDistrict.SantoDomingo;
        fallback = "NCPDya-Portal-SantoDomingo";
        break;
      case NCPDyaDistrict.Pacifica:
        kind = gamedataDistrict.Pacifica;
        fallback = "NCPDya-Portal-Pacifica";
        break;
      default:
        return this.Loc("NCPDya-Portal-UnavailableValue");
    }
    let record = MappinUtils.GetDistrictRecord(kind);
    if IsDefined(record) {
      let key = record.LocalizedName();
      if IsStringValid(key) {
        let text = GetLocalizedText(key);
        if IsStringValid(text) && NotEquals(text, key) {
          return text;
        }
      }
    }
    return this.Loc(fallback);
  }

  private func Amount(value: Int64) -> String {
    let groups: String;
    while value >= 1000l {
      let part = Cast<Int32>(value % 1000l);
      let padding = part < 10 ? "00" : part < 100 ? "0" : "";
      groups = "," + padding + IntToString(part) + groups;
      value = value / 1000l;
    }
    return StrReplaceAll(this.Loc("NCPDya-Portal-Money"), "{0}", IntToString(Cast<Int32>(value)) + groups);
  }

  private func Loc(key: String) -> String {
    let system = LocalizationSystem.GetInstance(this.m_deviceObject.GetGame());
    return IsDefined(system) ? system.GetText(key) : GetLocalizedText(key);
  }

  private func Place(widget: ref<inkWidget>, page: ref<inkCanvas>, x: Float, y: Float, width: Float, height: Float) -> Void {
    widget.SetAnchor(inkEAnchor.TopLeft);
    widget.SetMargin(new inkMargin(x * this.m_widthFactor, y, 0.0, 0.0));
    widget.SetSize(width * this.m_widthFactor, height);
    widget.Reparent(page);
  }

  private func Label(page: ref<inkCanvas>, value: String, x: Float, y: Float, width: Float, height: Float, size: Int32, color: HDRColor, style: CName) -> ref<inkText> {
    let label = new inkText();
    label.SetFontFamily("base\\gameplay\\gui\\fonts\\raj\\raj.inkfontfamily");
    label.SetFontStyle(style);
    label.SetFontSize(size);
    label.SetTintColor(color);
    label.SetFitToContent(false);
    label.SetContentHAlign(inkEHorizontalAlign.Fill);
    label.SetContentVAlign(inkEVerticalAlign.Fill);
    label.SetVerticalAlignment(textVerticalAlignment.Center);
    label.SetText(value);
    this.Place(label, page, x, y, width, height);
    return label;
  }

  private func Panel(page: ref<inkCanvas>, x: Float, y: Float, width: Float, height: Float, color: HDRColor) -> ref<inkRectangle> {
    let panel = new inkRectangle();
    panel.SetTintColor(color);
    this.Place(panel, page, x, y, width, height);
    return panel;
  }

  private func Picture(page: ref<inkCanvas>, atlas: ResRef, part: CName, x: Float, y: Float, width: Float, height: Float) -> Void {
    let picture = new inkImage();
    picture.SetAtlasResource(atlas);
    picture.SetTexturePart(part);
    this.Place(picture, page, x, y, width, height);
    picture.SetSize(width, height);
  }

  private func Rule(page: ref<inkCanvas>, y: Float) -> Void {
    this.Panel(page, 12.0, y, 701.0, 1.0, new HDRColor(0.22, 0.29, 0.31, 1.0));
  }

  private func PaymentButton(page: ref<inkCanvas>, caption: String, name: CName, callback: CName, x: Float, y: Float, width: Float, height: Float) -> Void {
    this.Panel(page, x, y, width, height, new HDRColor(0.20, 0.27, 0.29, 1.0));
    this.Panel(page, x + 1.0, y + 1.0, width - 2.0, height - 2.0, new HDRColor(0.088, 0.122, 0.133, 1.0));
    let label = this.Label(page, caption, x, y, width, height, 19, new HDRColor(0.37, 0.76, 0.85, 1.0), n"Regular");
    label.SetName(name);
    label.SetHorizontalAlignment(textHorizontalAlignment.Center);
    label.RegisterToCallback(n"OnRelease", this, callback);
    this.SetPayEnabled(label, false);
  }

  private func SetPayEnabled(widget: ref<inkWidget>, enabled: Bool) -> Void {
    widget.SetInteractive(enabled);
    widget.SetOpacity(enabled ? 1.0 : 0.45);
  }

}

@addMethod(BrowserController)
public final func NCPDyaPortalViewportSize() -> Vector2 {
  return inkWidgetRef.IsValid(this.m_pageContentRoot)
    ? inkWidgetRef.GetSize(this.m_pageContentRoot)
    : new Vector2(0.0, 0.0);
}

@addField(BrowserGameController)
private let m_ncpdyaFinePortal: ref<NCPDyaFinePortalListener>;

@wrapMethod(BrowserGameController)
protected cb func OnInitialize() -> Bool {
  let initialized = wrappedMethod();
  if !IsDefined(this.m_ncpdyaFinePortal) && IsDefined(this.GetOwnerEntity() as GameObject) {
    this.m_ncpdyaFinePortal = new NCPDyaFinePortalListener();
    this.m_ncpdyaFinePortal.Init(this);
  }
  return initialized;
}

@wrapMethod(BrowserGameController)
protected cb func OnUninitialize() -> Bool {
  if IsDefined(this.m_ncpdyaFinePortal) {
    this.m_ncpdyaFinePortal.Uninit();
    this.m_ncpdyaFinePortal = null;
  }
  return wrappedMethod();
}
