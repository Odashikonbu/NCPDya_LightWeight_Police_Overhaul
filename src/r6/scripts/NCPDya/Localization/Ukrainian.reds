module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaUkrainian extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Налагодження");
    this.Text("NCPDya-Settings-DebugLog", "Увімкнути журнал налагодження");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Записувати діагностичне повідомлення під час реєстрації налаштувань NCPDya.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Штрафи за районами");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Обліковувати штрафи окремо для кожного району.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Ліміт штрафів на район");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Встановлює максимальний баланс штрафів для кожного району в євродоларах.");
    this.Text("NCPDya-Settings-MurderFine", "Штраф за вбивство");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Встановлює штраф за вбивство цивільного в євродоларах.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Штраф за викрадення транспорту");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Встановлює штраф за викрадення транспорту, що спричинило розшук, у євродоларах.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Штраф за вбивство поліцейського");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Встановлює штраф за вбивство офіцера поліції в євродоларах.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Впізнання поліцією");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Дозволяє офіцерам NCPD розпочинати переслідування, коли вони помічають вас у районі з несплаченими штрафами.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Повідомлення цивільних про вбивство");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Дозволяє цивільним свідкам повідомляти поліцію про вбивство.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Повідомлення цивільних про викрадення авто");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Дозволяє цивільним викликати поліцію, коли їх силоміць витягають із транспортного засобу.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Час повідомлення");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Встановлює, скільки секунд потрібно свідку для завершення повідомлення.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Легалізувати напади на бандитів і корпоративних бійців");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Виключає напади на членів банд і корпоративних бійців із правил злочинів цього моду.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Інтеграція з модами на викрадення авто");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Використовує підтверджені події розшуку через викрадення з підтримуваних модів.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Дозволити збереження під час розшуку");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Знімає обмеження збереження гри через поліцейське переслідування.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Дозволити ліфти під час розшуку");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Знімає обмеження користування ліфтами через поліцейське переслідування.");
    this.Text("NCPDya-Settings-Fines", "Штрафи");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Злочини та свідки");
    this.Text("NCPDya-Settings-QualityOfLife", "Зручність");
    this.Text("NCPDya-Portal-Title", "Портал сплати штрафів NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD з нетерпінням чекає на вашу оплату!");
    this.Text("NCPDya-Portal-Service", "Онлайн-оплата штрафів для мешканців Найт-Сіті");
    this.Text("NCPDya-Portal-District", "Район");
    this.Text("NCPDya-Portal-Balance", "Заборгованість");
    this.Text("NCPDya-Portal-Total", "Усього до сплати");
    this.Text("NCPDya-Portal-Pay", "Сплатити");
    this.Text("NCPDya-Portal-PayAll", "Сплатити всі штрафи");
    this.Text("NCPDya-Portal-Paid", "Оплату завершено.");
    this.Text("NCPDya-Portal-Paying", "Сплата штрафів");
    this.Text("NCPDya-Portal-NothingDue", "Несплачених штрафів немає.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Недостатньо коштів.");
    this.Text("NCPDya-Portal-PaymentFailed", "Помилка оплати. Ваші штрафи не змінилися.");
    this.Text("NCPDya-Portal-ReviewRequired", "Не вдалося перевірити платіж. Перевірте баланс. Оплату призупинено.");
    this.Text("NCPDya-Portal-Unavailable", "Реєстр штрафів недоступний. Відкрийте портал ще раз.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Вотсон");
    this.Text("NCPDya-Portal-Westbrook", "Вестбрук");
    this.Text("NCPDya-Portal-CityCenter", "Центр міста");
    this.Text("NCPDya-Portal-Heywood", "Гейвуд");
    this.Text("NCPDya-Portal-SantoDomingo", "Санто-Домінго");
    this.Text("NCPDya-Portal-Pacifica", "Пасифіка");
    this.Text("NCPDya-Portal-Previous", "Назад");
    this.Text("NCPDya-Portal-Next", "Далі");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
