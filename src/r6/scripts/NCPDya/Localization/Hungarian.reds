module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaHungarian extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "Hibakeresés");
    this.Text("NCPDya-Settings-DebugLog", "Hibakeresési napló engedélyezése");
    this.Text("NCPDya-Settings-DebugLog-Tip", "Diagnosztikai üzenetet naplóz, amikor az NCPDya regisztrálja a beállításait.");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "Kerületi bírságok");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "Minden kerület bírságait külön tartja nyilván.");
    this.Text("NCPDya-Settings-DistrictFineCap", "Kerületi bírságplafon");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "Beállítja az egyes kerületek maximális bírságegyenlegét eurodollárban.");
    this.Text("NCPDya-Settings-MurderFine", "Gyilkossági bírság");
    this.Text("NCPDya-Settings-MurderFine-Tip", "Beállítja egy civil megöléséért járó bírságot eurodollárban.");
    this.Text("NCPDya-Settings-VehicleTheftFine", "Járműlopási bírság");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "Beállítja a körözést kiváltó járműlopás bírságát eurodollárban.");
    this.Text("NCPDya-Settings-PoliceKillingFine", "Rendőrgyilkossági bírság");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "Beállítja egy rendőr megöléséért járó bírságot eurodollárban.");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "Rendőri felismerés");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "Az NCPD rendőrei üldözést indíthatnak, ha olyan kerületben látnak meg, ahol kifizetetlen bírságod van.");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "Civil gyilkossági bejelentések");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "Engedélyezi, hogy a civil szemtanúk jelentsék a gyilkosságot a rendőrségnek.");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "Civil járműrablási bejelentések");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "Engedélyezi, hogy a civilek hívják a rendőrséget, ha kirángatják őket a járművükből.");
    this.Text("NCPDya-Settings-MurderReportSeconds", "Bejelentési idő");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "Beállítja, hány másodperc alatt fejez be egy szemtanú egy bejelentést.");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "Bandatagok és céges harcosok elleni támadások legalizálása");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "Mentesíti a bandatagok és céges harcosok elleni támadásokat a mod bűncselekmény-szabályai alól.");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "Járműlopás-mod integráció");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "Felhasználja a támogatott járműlopás-modok megerősített, lopáshoz kapcsolódó körözési eseményeit.");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "Mentés engedélyezése körözés alatt");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "Feloldja a rendőri üldözés miatti mentési korlátozást.");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "Liftek engedélyezése körözés alatt");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "Feloldja a rendőri üldözés miatti liftkorlátozást.");
    this.Text("NCPDya-Settings-Fines", "Bírságok");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "Bűncselekmények és tanúk");
    this.Text("NCPDya-Settings-QualityOfLife", "Kényelmi funkciók");
    this.Text("NCPDya-Portal-Title", "NCPD Bírságfizetési Portál");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "Az NCPD várja a befizetését!");
    this.Text("NCPDya-Portal-Service", "Online bírságfizetés Night City lakosainak");
    this.Text("NCPDya-Portal-District", "Kerület");
    this.Text("NCPDya-Portal-Balance", "Tartozás");
    this.Text("NCPDya-Portal-Total", "Összes tartozás");
    this.Text("NCPDya-Portal-Pay", "Fizetés");
    this.Text("NCPDya-Portal-PayAll", "Összes bírság kifizetése");
    this.Text("NCPDya-Portal-Paid", "Fizetés teljesítve.");
    this.Text("NCPDya-Portal-Paying", "Bírságok fizetése");
    this.Text("NCPDya-Portal-NothingDue", "Nincs esedékes bírság.");
    this.Text("NCPDya-Portal-InsufficientFunds", "Nincs elég pénz.");
    this.Text("NCPDya-Portal-PaymentFailed", "Sikertelen fizetés. A bírságai változatlanok maradtak.");
    this.Text("NCPDya-Portal-ReviewRequired", "A fizetést nem sikerült ellenőrizni. Ellenőrizze egyenlegét. A fizetés szünetel.");
    this.Text("NCPDya-Portal-Unavailable", "A bírságnyilvántartás nem elérhető. Nyissa meg újra a portált.");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "Watson");
    this.Text("NCPDya-Portal-Westbrook", "Westbrook");
    this.Text("NCPDya-Portal-CityCenter", "Belváros");
    this.Text("NCPDya-Portal-Heywood", "Heywood");
    this.Text("NCPDya-Portal-SantoDomingo", "Santo Domingo");
    this.Text("NCPDya-Portal-Pacifica", "Pacifica");
    this.Text("NCPDya-Portal-Previous", "Előző");
    this.Text("NCPDya-Portal-Next", "Köv.");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
