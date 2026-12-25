module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaKorean extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "디버그");
    this.Text("NCPDya-Settings-DebugLog", "디버그 로그 활성화");
    this.Text("NCPDya-Settings-DebugLog-Tip", "NCPDya가 설정을 등록할 때 진단 메시지를 로그에 기록합니다.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "구역별 벌금");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "구역별로 벌금을 별도로 기록합니다.");
    this.Text("NCPDya-Settings-DistrictFineCap", "구역별 벌금 상한");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "각 구역의 최대 벌금 잔액을 유로달러 단위로 설정합니다.");
    this.Text("NCPDya-Settings-MurderFine", "살인 벌금");
    this.Text("NCPDya-Settings-MurderFine-Tip", "민간인 살해 시 부과되는 벌금을 유로달러 단위로 설정합니다.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "차량 절도 벌금");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "수배로 이어진 차량 절도의 벌금을 유로달러 단위로 설정합니다.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "경찰 살해 벌금");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "경찰관 살해 시 부과되는 벌금을 유로달러 단위로 설정합니다.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "경찰 인식 추격");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "미납 벌금이 있는 구역에서 NCPD 경관에게 발각되면 추격을 시작합니다.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "민간인 살인 신고");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "살인을 목격한 민간인이 경찰에 신고할 수 있도록 합니다.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "민간인 차량 강탈 신고");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "차량에서 강제로 끌려 나온 민간인이 경찰에 신고하도록 합니다.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "신고 소요 시간");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "목격자가 신고를 완료하는 데 걸리는 시간(초)을 설정합니다.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "갱단원 및 기업 전투원 공격 합법화");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "갱단원과 기업 전투원에 대한 공격을 이 모드의 범죄 규칙에서 제외합니다.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "차량 절도 모드 연동");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "지원되는 차량 절도 모드에서 확인된 절도 관련 수배 이벤트를 사용합니다.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "수배 중 저장 허용");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "경찰 추격으로 인한 저장 제한을 해제합니다.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "수배 중 엘리베이터 허용");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "경찰 추격으로 인한 엘리베이터 이용 제한을 해제합니다.");
    this.Text("NCPDya-Settings-Fines", "벌금");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "범죄 및 목격자");
    this.Text("NCPDya-Settings-QualityOfLife", "편의 기능");
    this.Text("NCPDya-Portal-Title", "NCPD 벌금 납부 포털");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD는 여러분의 납부를 기다립니다!");
    this.Text("NCPDya-Portal-Service", "나이트 시티 시민을 위한 온라인 벌금 납부 서비스");
    this.Text("NCPDya-Portal-District", "관할 구역");
    this.Text("NCPDya-Portal-Balance", "미납 잔액");
    this.Text("NCPDya-Portal-Total", "미납 합계");
    this.Text("NCPDya-Portal-Pay", "납부");
    this.Text("NCPDya-Portal-PayAll", "모든 벌금 납부");
    this.Text("NCPDya-Portal-Paid", "납부가 완료되었습니다.");
    this.Text("NCPDya-Portal-Paying", "벌금 납부 중");
    this.Text("NCPDya-Portal-NothingDue", "미납된 벌금이 없습니다.");
    this.Text("NCPDya-Portal-InsufficientFunds", "잔액이 부족합니다.");
    this.Text("NCPDya-Portal-PaymentFailed", "납부에 실패했습니다. 벌금 잔액은 변경되지 않았습니다.");
    this.Text("NCPDya-Portal-ReviewRequired", "결제를 확인할 수 없습니다. 소지금을 확인하세요. 납부가 일시 중지되었습니다.");
    this.Text("NCPDya-Portal-Unavailable", "벌금 원장을 불러올 수 없습니다. 포털을 다시 열어 시도하세요.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "왓슨");
    this.Text("NCPDya-Portal-Westbrook", "웨스트브룩");
    this.Text("NCPDya-Portal-CityCenter", "시티 센터");
    this.Text("NCPDya-Portal-Heywood", "헤이우드");
    this.Text("NCPDya-Portal-SantoDomingo", "산토 도밍고");
    this.Text("NCPDya-Portal-Pacifica", "퍼시피카");
    this.Text("NCPDya-Portal-Previous", "이전");
    this.Text("NCPDya-Portal-Next", "다음");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
