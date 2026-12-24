module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaJapanese extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya - Lightweight Police Overhaul");
    this.Text("NCPDya-Settings-Debug", "デバッグ");
    this.Text("NCPDya-Settings-DebugLog", "デバッグログを有効にする");
    this.Text("NCPDya-Settings-DebugLog-Tip", "NCPDya の設定を登録するときに診断情報をログに記録します。");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "地区別罰金");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "地区ごとに罰金を記録します。");
    this.Text("NCPDya-Settings-DistrictFineCap", "地区ごとの罰金上限");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "地区ごとの罰金残高の上限を、ユーロドルで設定します。");
    this.Text("NCPDya-Settings-MurderFine", "殺人の罰金");
    this.Text("NCPDya-Settings-MurderFine-Tip", "一般市民を殺害した場合の罰金を、ユーロドルで設定します。");
    this.Text("NCPDya-Settings-VehicleTheftFine", "車両窃盗の罰金");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "手配につながった車両窃盗の罰金を、ユーロドルで設定します。");
    this.Text("NCPDya-Settings-PoliceKillingFine", "警官殺害の罰金");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "警官を殺害した場合の罰金を、ユーロドルで設定します。");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "警官による再発見");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "未払いの罰金がある地区でNCPDの警官に発見されると、手配されます。");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "市民による殺人の通報");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "殺人を目撃した一般市民が警察に通報できるようにします。");
    this.Text("NCPDya-Settings-MurderReportSeconds", "通報にかかる時間");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "目撃者が通報を完了するまでの秒数を設定します。");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "ギャング・企業戦闘員への攻撃を合法化");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "ギャングと企業戦闘員への攻撃を、このMODの犯罪判定から除外します。");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "車両窃盗MODとの連携");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "対応MODで発生した、車両窃盗に由来する手配を罰金判定に利用します。");
    this.Text("NCPDya-Settings-PoliceWithdrawalEnabled", "警察の一時撤退");
    this.Text("NCPDya-Settings-PoliceWithdrawalEnabled-Tip", "追跡中に警官の死者数が基準に達すると、警察が一時撤退します。");
    this.Text("NCPDya-Settings-WithdrawalThreshold1", "手配度★1の撤退閾値");
    this.Text("NCPDya-Settings-WithdrawalThreshold1-Tip", "手配度★1で警察が撤退するまでに必要な警官の死者数を設定します。");
    this.Text("NCPDya-Settings-WithdrawalThreshold2", "手配度★2の撤退閾値");
    this.Text("NCPDya-Settings-WithdrawalThreshold2-Tip", "手配度★2で警察が撤退するまでに必要な警官の死者数を設定します。");
    this.Text("NCPDya-Settings-WithdrawalThreshold3", "手配度★3の撤退閾値");
    this.Text("NCPDya-Settings-WithdrawalThreshold3-Tip", "手配度★3で警察が撤退するまでに必要な警官の死者数を設定します。");
    this.Text("NCPDya-Settings-WithdrawalThreshold4", "手配度★4の撤退閾値");
    this.Text("NCPDya-Settings-WithdrawalThreshold4-Tip", "手配度★4で警察が撤退するまでに必要な警官の死者数を設定します。");
    this.Text("NCPDya-Settings-WithdrawalThreshold5", "手配度★5の撤退閾値");
    this.Text("NCPDya-Settings-WithdrawalThreshold5-Tip", "手配度★5で警察が撤退するまでに必要な警官の死者数を設定します。");
    this.Text("NCPDya-Settings-WithdrawalSeconds", "撤退時間");
    this.Text("NCPDya-Settings-WithdrawalSeconds-Tip", "警察が一時撤退する秒数を設定します。");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "手配中のセーブを許可");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "警察の手配によるセーブ制限を解除します。");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "手配中のエレベーター利用を許可");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "警察の手配によるエレベーター利用制限を解除します。");
    this.Text("NCPDya-Settings-Fines", "罰金");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "犯罪と目撃者");
    this.Text("NCPDya-Settings-PoliceWithdrawal", "警察撤退");
    this.Text("NCPDya-Settings-QualityOfLife", "利便性");
  }
}
