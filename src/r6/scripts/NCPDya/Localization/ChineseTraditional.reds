module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaChineseTraditional extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "除錯");
    this.Text("NCPDya-Settings-DebugLog", "啟用除錯日誌");
    this.Text("NCPDya-Settings-DebugLog-Tip", "當 NCPDya 註冊設定時記錄一條診斷訊息。");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "分區罰款");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "依地區分別記錄罰款。");
    this.Text("NCPDya-Settings-DistrictFineCap", "單區罰款上限");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "設定每個地區的最高罰款餘額（歐元）。");
    this.Text("NCPDya-Settings-MurderFine", "謀殺罰款");
    this.Text("NCPDya-Settings-MurderFine-Tip", "設定殺害平民的罰款金額（歐元）。");
    this.Text("NCPDya-Settings-VehicleTheftFine", "竊車罰款");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "設定觸發通緝的竊車行為之罰款金額（歐元）。");
    this.Text("NCPDya-Settings-PoliceKillingFine", "殺警罰款");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "設定殺害警員的罰款金額（歐元）。");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "警方辨識追捕");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "當你在欠有罰款的地區被 NCPD 警員發現時，警員將展開追捕。");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "平民目擊謀殺報案");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "允許目擊謀殺的平民向警方報案。");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "平民遭搶車報案");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "允許被強行拖出車輛的平民向警方報案。");
    this.Text("NCPDya-Settings-MurderReportSeconds", "報案時間");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "設定目擊者完成報案所需的秒數。");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "合法化攻擊幫派成員與企業戰鬥人員");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "將攻擊幫派成員與企業戰鬥人員排除在本模組的犯罪判定之外。");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "竊車模組整合");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "使用受支援的竊車模組中已確認由竊車觸發的通緝事件。");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "通緝時允許存檔");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "解除警方追捕造成的存檔限制。");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "通緝時允許搭乘電梯");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "解除警方追捕造成的電梯使用限制。");
    this.Text("NCPDya-Settings-Fines", "罰款");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "犯罪與目擊者");
    this.Text("NCPDya-Settings-QualityOfLife", "便利功能");
    this.Text("NCPDya-Portal-Title", "NCPD 罰款繳納入口");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD 期待您的付款！");
    this.Text("NCPDya-Portal-Service", "夜城居民線上罰款繳納服務");
    this.Text("NCPDya-Portal-District", "管轄地區");
    this.Text("NCPDya-Portal-Balance", "未繳餘額");
    this.Text("NCPDya-Portal-Total", "未繳總計");
    this.Text("NCPDya-Portal-Pay", "繳納");
    this.Text("NCPDya-Portal-PayAll", "繳納全部罰款");
    this.Text("NCPDya-Portal-Paid", "繳納完成。");
    this.Text("NCPDya-Portal-Paying", "正在繳納罰款");
    this.Text("NCPDya-Portal-NothingDue", "目前沒有未繳罰款。");
    this.Text("NCPDya-Portal-InsufficientFunds", "餘額不足。");
    this.Text("NCPDya-Portal-PaymentFailed", "繳納失敗。您的罰款餘額未變動。");
    this.Text("NCPDya-Portal-ReviewRequired", "無法驗證扣款。請檢查您的餘額。付款已暫停。");
    this.Text("NCPDya-Portal-Unavailable", "無法取得罰款帳本。請重新開啟頁面再試一次。");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "華生區");
    this.Text("NCPDya-Portal-Westbrook", "威斯布魯克");
    this.Text("NCPDya-Portal-CityCenter", "市中心");
    this.Text("NCPDya-Portal-Heywood", "海伍德");
    this.Text("NCPDya-Portal-SantoDomingo", "聖多明哥");
    this.Text("NCPDya-Portal-Pacifica", "太平洲");
    this.Text("NCPDya-Portal-Previous", "上一頁");
    this.Text("NCPDya-Portal-Next", "下一頁");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
