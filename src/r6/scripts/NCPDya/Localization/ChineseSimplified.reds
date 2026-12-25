module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaChineseSimplified extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "调试");
    this.Text("NCPDya-Settings-DebugLog", "启用调试日志");
    this.Text("NCPDya-Settings-DebugLog-Tip", "在 NCPDya 注册设置时输出一条诊断日志。");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "分区罚款");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "按地区分别记录罚款。");
    this.Text("NCPDya-Settings-DistrictFineCap", "单区罚款上限");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "设置每个地区的最高罚款余额（欧元）。");
    this.Text("NCPDya-Settings-MurderFine", "谋杀罚款");
    this.Text("NCPDya-Settings-MurderFine-Tip", "设置杀害平民的罚款金额（欧元）。");
    this.Text("NCPDya-Settings-VehicleTheftFine", "盗车罚款");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "设置触发通缉的盗车行为的罚款金额（欧元）。");
    this.Text("NCPDya-Settings-PoliceKillingFine", "袭警致死罚款");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "设置杀害警员的罚款金额（欧元）。");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "警方识别通缉");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "当你在欠有罚款的地区被 NCPD 警员发现时，警员将发起追捕。");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "平民目击谋杀报警");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "允许目击谋杀的平民向警方报案。");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "平民遭劫车报警");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "允许被强行拽出车辆的平民向警方报案。");
    this.Text("NCPDya-Settings-MurderReportSeconds", "报警耗时");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "设置目击者完成报警所需的秒数。");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "合法化攻击帮派成员与公司战斗人员");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "将攻击帮派成员和公司战斗人员的行为排除在本模组的犯罪判定之外。");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "盗车模组联动");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "接收受支持的盗车模组中已确认由盗车触发的通缉事件。");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "通缉时允许存档");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "解除警方追捕导致的存档限制。");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "通缉时允许使用电梯");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "解除警方追捕导致的电梯使用限制。");
    this.Text("NCPDya-Settings-Fines", "罚款");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "犯罪与目击者");
    this.Text("NCPDya-Settings-QualityOfLife", "便利性");
    this.Text("NCPDya-Portal-Title", "NCPD 罚款缴纳门户");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD 期待您的付款！");
    this.Text("NCPDya-Portal-Service", "夜之城居民在线罚款缴纳服务");
    this.Text("NCPDya-Portal-District", "管辖地区");
    this.Text("NCPDya-Portal-Balance", "未缴余额");
    this.Text("NCPDya-Portal-Total", "未缴总额");
    this.Text("NCPDya-Portal-Pay", "缴纳");
    this.Text("NCPDya-Portal-PayAll", "缴纳全部罚款");
    this.Text("NCPDya-Portal-Paid", "缴纳完成。");
    this.Text("NCPDya-Portal-Paying", "正在缴纳罚款");
    this.Text("NCPDya-Portal-NothingDue", "当前没有未缴罚款。");
    this.Text("NCPDya-Portal-InsufficientFunds", "余额不足。");
    this.Text("NCPDya-Portal-PaymentFailed", "缴纳失败。您的罚款余额未发生变化。");
    this.Text("NCPDya-Portal-ReviewRequired", "无法验证扣款。请检查您的余额。支付已暂停。");
    this.Text("NCPDya-Portal-Unavailable", "无法获取罚款账本。请重新打开页面再试。");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "沃森区");
    this.Text("NCPDya-Portal-Westbrook", "威斯特布鲁克");
    this.Text("NCPDya-Portal-CityCenter", "市中心");
    this.Text("NCPDya-Portal-Heywood", "海伍德");
    this.Text("NCPDya-Portal-SantoDomingo", "圣多明戈");
    this.Text("NCPDya-Portal-Pacifica", "太平洲");
    this.Text("NCPDya-Portal-Previous", "上一页");
    this.Text("NCPDya-Portal-Next", "下一页");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
