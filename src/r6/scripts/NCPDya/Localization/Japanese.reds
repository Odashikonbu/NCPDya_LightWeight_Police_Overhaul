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
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "市民による車両強奪の通報");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "乗車中に車両を奪われた一般市民が警察に通報します。");
    this.Text("NCPDya-Settings-MurderReportSeconds", "通報にかかる時間");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "目撃者が通報を完了するまでの秒数を設定します。");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "ギャング・企業戦闘員への攻撃を合法化");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "ギャングと企業戦闘員への攻撃を、このMODの犯罪判定から除外します。");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "車両窃盗MODとの連携");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "対応MODで発生した、車両窃盗に由来する手配を罰金判定に利用します。");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "手配中のセーブを許可");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "警察の手配によるセーブ制限を解除します。");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "手配中のエレベーター利用を許可");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "警察の手配によるエレベーター利用制限を解除します。");
    this.Text("NCPDya-Settings-Fines", "罰金");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "犯罪と目撃者");
    this.Text("NCPDya-Settings-QualityOfLife", "利便性");
    this.Text("NCPDya-Portal-Title", "NCPD罰金清算フォーム");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPDは皆様のお支払いをお待ちしています！");
    this.Text("NCPDya-Portal-Service", "市民向けオンライン罰金清算サービス");
    this.Text("NCPDya-Portal-District", "管轄地区");
    this.Text("NCPDya-Portal-Balance", "未清算額");
    this.Text("NCPDya-Portal-Total", "未清算合計");
    this.Text("NCPDya-Portal-Pay", "清算");
    this.Text("NCPDya-Portal-PayAll", "すべての罰金を清算する");
    this.Text("NCPDya-Portal-Paid", "清算が完了しました。");
    this.Text("NCPDya-Portal-Paying", "罰金を清算中");
    this.Text("NCPDya-Portal-NothingDue", "未清算の罰金はありません。");
    this.Text("NCPDya-Portal-InsufficientFunds", "所持金が不足しています。");
    this.Text("NCPDya-Portal-PaymentFailed", "清算に失敗しました。罰金残高は変更されていません。");
    this.Text("NCPDya-Portal-ReviewRequired", "引き落としを確認できませんでした。清算を停止しました。所持金を確認してください。");
    this.Text("NCPDya-Portal-Unavailable", "罰金台帳を取得できません。ページを開き直してください。");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "ワトソン");
    this.Text("NCPDya-Portal-Westbrook", "ウェストブルック");
    this.Text("NCPDya-Portal-CityCenter", "シティ・センター");
    this.Text("NCPDya-Portal-Heywood", "ヘイウッド");
    this.Text("NCPDya-Portal-SantoDomingo", "サントドミンゴ");
    this.Text("NCPDya-Portal-Pacifica", "パシフィカ");
    this.Text("NCPDya-Portal-Previous", "前へ");
    this.Text("NCPDya-Portal-Next", "次へ");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
