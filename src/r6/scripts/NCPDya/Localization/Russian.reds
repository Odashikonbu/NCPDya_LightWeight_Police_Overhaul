module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaRussian extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Отладка");
    this.Text("NCPDya-Settings-DebugLog", "Включить журнал отладки");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Записывать диагностическое сообщение при регистрации настроек NCPDya.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Штрафы по районам");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Учитывать штрафы отдельно для каждого района.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Лимит штрафов на район");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Задаёт максимальную сумму штрафов для каждого района в евродолларах.");
    this.Text("NCPDya-Settings-MurderFine", "Штраф за убийство");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Задаёт штраф за убийство гражданского в евродолларах.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Штраф за угон транспорта");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Задаёт штраф за угон транспорта, вызвавший розыск, в евродолларах.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Штраф за убийство полицейского");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Задаёт штраф за убийство офицера полиции в евродолларах.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Опознание полицией");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Позволяет офицерам NCPD начинать погоню при встрече с вами в районе с неоплаченными штрафами.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Сообщения гражданских об убийстве");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Позволяет гражданским свидетелям сообщать об убийстве в полицию.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Сообщения гражданских об угоне");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Позволяет гражданским вызывать полицию, когда их вытаскивают из машины.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Время сообщения");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Задаёт количество секунд, необходимое свидетелю для завершения звонка в полицию.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Легализовать нападения на бандитов и бойцов корпораций");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Исключает нападения на членов банд и бойцов корпораций из правил преступлений мода.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Интеграция с модами на угон транспорта");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Использовать подтверждённые события розыска за угон из поддерживаемых модов.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Разрешить сохранение в розыске");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Снимает ограничение на сохранение игры во время полицейской погони.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Разрешить лифты в розыске");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Снимает ограничение на использование лифтов во время полицейской погони.");
    this.Text("NCPDya-Settings-Fines", "Штрафы");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Преступления и свидетели");
    this.Text("NCPDya-Settings-QualityOfLife", "Удобство");
    this.Text("NCPDya-Portal-Title", "Портал оплаты штрафов NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD с нетерпением ждёт вашей оплаты!");
    this.Text("NCPDya-Portal-Service", "Онлайн-оплата штрафов для жителей Найт-Сити");
    this.Text("NCPDya-Portal-District", "Район");
    this.Text("NCPDya-Portal-Balance", "Задолженность");
    this.Text("NCPDya-Portal-Total", "Всего к оплате");
    this.Text("NCPDya-Portal-Pay", "Оплатить");
    this.Text("NCPDya-Portal-PayAll", "Оплатить все штрафы");
    this.Text("NCPDya-Portal-Paid", "Оплата завершена.");
    this.Text("NCPDya-Portal-Paying", "Оплата штрафов");
    this.Text("NCPDya-Portal-NothingDue", "Неоплаченных штрафов нет.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Недостаточно средств.");
    this.Text("NCPDya-Portal-PaymentFailed", "Ошибка оплаты. Ваши штрафы не изменились.");
    this.Text("NCPDya-Portal-ReviewRequired", "Не удалось подтвердить платёж. Проверьте баланс. Оплата приостановлена.");
    this.Text("NCPDya-Portal-Unavailable", "Реестр штрафов недоступен. Откройте портал заново.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Уотсон");
    this.Text("NCPDya-Portal-Westbrook", "Уэстбрук");
    this.Text("NCPDya-Portal-CityCenter", "Городской центр");
    this.Text("NCPDya-Portal-Heywood", "Хейвуд");
    this.Text("NCPDya-Portal-SantoDomingo", "Санто-Доминго");
    this.Text("NCPDya-Portal-Pacifica", "Пасифика");
    this.Text("NCPDya-Portal-Previous", "Назад");
    this.Text("NCPDya-Portal-Next", "Далее");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
