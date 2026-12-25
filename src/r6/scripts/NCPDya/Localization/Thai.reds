module NCPDya.Localization

import Codeware.Localization.*

public class NCPDyaThai extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("NCPDya-Name", "NCPDya");
    this.Text("NCPDya-Settings-Debug", "ดีบัก");
    this.Text("NCPDya-Settings-DebugLog", "เปิดใช้งานบันทึกดีบัก");
    this.Text("NCPDya-Settings-DebugLog-Tip", "บันทึกข้อความวินิจฉัยเมื่อ NCPDya ลงทะเบียนการตั้งค่า");
    this.Text("NCPDya-Settings-DistrictFinesEnabled", "ค่าปรับแยกตามเขต");
    this.Text("NCPDya-Settings-DistrictFinesEnabled-Tip", "บันทึกค่าปรับแยกตามแต่ละเขต");
    this.Text("NCPDya-Settings-DistrictFineCap", "เพดานค่าปรับต่อเขต");
    this.Text("NCPDya-Settings-DistrictFineCap-Tip", "กำหนดยอดค่าปรับสูงสุดต่อเขตในหน่วยยูโรดอลลาร์");
    this.Text("NCPDya-Settings-MurderFine", "ค่าปรับข้อหาฆาตกรรม");
    this.Text("NCPDya-Settings-MurderFine-Tip", "กำหนดค่าปรับสำหรับการสังหารพลเรือนในหน่วยยูโรดอลลาร์");
    this.Text("NCPDya-Settings-VehicleTheftFine", "ค่าปรับข้อหาขโมยยานพาหนะ");
    this.Text("NCPDya-Settings-VehicleTheftFine-Tip", "กำหนดค่าปรับสำหรับการขโมยยานพาหนะที่ทำให้ถูกตำรวจตามล่าในหน่วยยูโรดอลลาร์");
    this.Text("NCPDya-Settings-PoliceKillingFine", "ค่าปรับข้อหาสังหารตำรวจ");
    this.Text("NCPDya-Settings-PoliceKillingFine-Tip", "กำหนดค่าปรับสำหรับการสังหารเจ้าหน้าที่ตำรวจในหน่วยยูโรดอลลาร์");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled", "การจดจำโดยตำรวจ");
    this.Text("NCPDya-Settings-PoliceRecognitionEnabled-Tip", "ให้เจ้าหน้าที่ NCPD เริ่มไล่ล่าเมื่อพบคุณในเขตที่คุณค้างชำระค่าปรับ");
    this.Text("NCPDya-Settings-MurderReportsEnabled", "การแจ้งเหตุฆาตกรรมโดยพลเรือน");
    this.Text("NCPDya-Settings-MurderReportsEnabled-Tip", "อนุญาตให้พยานพลเรือนแจ้งเหตุฆาตกรรมต่อตำรวจได้");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled", "การแจ้งเหตุปล้นรถโดยพลเรือน");
    this.Text("NCPDya-Settings-VehicleHijackReportsEnabled-Tip", "อนุญาตให้พลเรือนโทรแจ้งตำรวจเมื่อถูกบังคับให้ออกจากยานพาหนะ");
    this.Text("NCPDya-Settings-MurderReportSeconds", "ระยะเวลาการแจ้งเหตุ");
    this.Text("NCPDya-Settings-MurderReportSeconds-Tip", "กำหนดจำนวนวินาทีที่พยานใช้ในการแจ้งเหตุให้เสร็จสมบูรณ์");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks", "ยกเว้นโทษการโจมตีสมาชิกแก๊งและนักรบองค์กร");
    this.Text("NCPDya-Settings-LegalizeCombatantAttacks-Tip", "ยกเว้นการโจมตีสมาชิกแก๊งและนักรบองค์กรจากกฎอาชญากรรมของม็อดนี้");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled", "เชื่อมต่อกับม็อดขโมยยานพาหนะ");
    this.Text("NCPDya-Settings-VehicleTheftIntegrationEnabled-Tip", "ใช้เหตุการณ์การถูกตามล่าที่ยืนยันแล้วจากการขโมยรถของม็อดที่รองรับ");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted", "อนุญาตให้เซฟขณะถูกตามล่า");
    this.Text("NCPDya-Settings-AllowSaveWhileWanted-Tip", "ยกเลิกข้อจำกัดการเซฟเกมที่เกิดจากการไล่ล่าของตำรวจ");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted", "อนุญาตให้ใช้ลิฟต์ขณะถูกตามล่า");
    this.Text("NCPDya-Settings-AllowElevatorsWhileWanted-Tip", "ยกเลิกข้อจำกัดการใช้ลิฟต์ที่เกิดจากการไล่ล่าของตำรวจ");
    this.Text("NCPDya-Settings-Fines", "ค่าปรับ");
    this.Text("NCPDya-Settings-CrimesAndWitnesses", "อาชญากรรมและพยาน");
    this.Text("NCPDya-Settings-QualityOfLife", "ความสะดวกสบาย");
    this.Text("NCPDya-Portal-Title", "พอร์ทัลชำระค่าปรับ NCPD");
    this.Text("NCPDya-Portal-Agency", "NCPD");
    this.Text("NCPDya-Portal-Motto", "PROTECT AND SERVE");
    this.Text("NCPDya-Portal-Greeting", "NCPD รอรับการชำระเงินจากคุณอยู่!");
    this.Text("NCPDya-Portal-Service", "บริการชำระค่าปรับออนไลน์สำหรับพลเมืองไนท์ซิตี้");
    this.Text("NCPDya-Portal-District", "เขต");
    this.Text("NCPDya-Portal-Balance", "ยอดค้างชำระ");
    this.Text("NCPDya-Portal-Total", "รวมยอดค้างชำระ");
    this.Text("NCPDya-Portal-Pay", "ชำระ");
    this.Text("NCPDya-Portal-PayAll", "ชำระค่าปรับทั้งหมด");
    this.Text("NCPDya-Portal-Paid", "ชำระเงินเรียบร้อยแล้ว");
    this.Text("NCPDya-Portal-Paying", "กำลังชำระค่าปรับ");
    this.Text("NCPDya-Portal-NothingDue", "ไม่มีค่าปรับค้างชำระ");
    this.Text("NCPDya-Portal-InsufficientFunds", "เงินไม่เพียงพอ");
    this.Text("NCPDya-Portal-PaymentFailed", "การชำระเงินล้มเหลว ยอดค่าปรับของคุณไม่เปลี่ยนแปลง");
    this.Text("NCPDya-Portal-ReviewRequired", "ไม่สามารถยืนยันการชำระเงินได้ โปรดตรวจสอบยอดเงิน ระบบหยุดการชำระเงินชั่วคราว");
    this.Text("NCPDya-Portal-Unavailable", "ไม่สามารถเข้าถึงบัญชีค่าปรับได้ โปรดเปิดหน้าพอร์ทัลใหม่อีกครั้ง");
    this.Text("NCPDya-Portal-UnavailableValue", "—");
    this.Text("NCPDya-Portal-Footer", "NIGHT CITY POLICE DEPARTMENT");
    this.Text("NCPDya-Portal-Money", "{0} €$");
    this.Text("NCPDya-Portal-Watson", "วัตสัน");
    this.Text("NCPDya-Portal-Westbrook", "เวสต์บรู๊ก");
    this.Text("NCPDya-Portal-CityCenter", "ใจกลางเมือง");
    this.Text("NCPDya-Portal-Heywood", "เฮย์วูด");
    this.Text("NCPDya-Portal-SantoDomingo", "ซานโต โดมิงโก");
    this.Text("NCPDya-Portal-Pacifica", "แปซิฟิกา");
    this.Text("NCPDya-Portal-Previous", "ก่อนหน้า");
    this.Text("NCPDya-Portal-Next", "ถัดไป");
    this.Text("NCPDya-Portal-Page", "{0}/2");
  }
}
