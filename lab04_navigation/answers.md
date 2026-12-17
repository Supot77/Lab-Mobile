# Lab L4 · answers.md (TH)

ชื่อ-สกุล: สุพจน์ บำรุง
รหัสนักศึกษา: 67125013
ลิงก์ repo: https://github.com/Supot77/Lab-Mobile

## Q1 · Story สู่โค้ด
แต่ละหน้าจอและลูกศร ตอบ story ข้อไหน? เลือกลูกศรหนึ่งเส้นบนแผนผัง แล้วชี้บรรทัด push/pop ที่ตรงกันในโค้ดของคุณ

หน้า `HomeScreen` (`lib/screens/home_screen.dart`) ตอบ story **S1** (ดูรายการ task), ลูกศรระหว่าง `HomeScreen` กับ `AddScreen` ตอบ **S2** (เพิ่ม task ใหม่), ลูกศรระหว่าง `HomeScreen` กับ `DetailScreen` ตอบ **S3** (เปิด task แล้วกดทำเสร็จ), และลูกศรกด back ที่คืนค่า `null` กลับมาโดยรายการเดิมไม่หายตอบ **S4**
ตัวอย่างลูกศร **S2**: ฝั่งส่งออกอยู่ที่ `_openAdd()` ใน `lib/screens/home_screen.dart` บรรทัด 19–22 (`await Navigator.push(context, MaterialPageRoute<Task>(builder: (_) => const AddScreen()))`) และฝั่งส่งผลลัพธ์กลับอยู่ที่ `onSubmitted` ใน `lib/screens/add_screen.dart` บรรทัด 18 (`Navigator.pop(context, Task(t));`)

## Q2 · การไหลของข้อมูล
ทำไม Detail รับ Task ทาง constructor และ Home `await` ผลลัพธ์ แทนที่หน้าจออื่นจะแก้ลิสต์ของ Home เอง? ถ้าผู้ใช้กด back ค่าที่ได้คืออะไร และโค้ดคุณรับมืออย่างไร?

เพราะ `_tasks` เป็น state ของ `HomeScreen` จึงควรให้ `HomeScreen` เป็นเจ้าของข้อมูลและแก้ลิสต์ผ่าน `setState()` เพียงที่เดียว ส่วน `AddScreen` และ `DetailScreen` รับข้อมูลผ่าน constructor และส่งผลลัพธ์กลับผ่าน `Navigator.pop` เพื่อไม่ให้แต่ละหน้าจอผูกติดกันและลดปัญหา UI ไม่อัปเดต
ถ้าผู้ใช้กด back โดยไม่ได้บันทึกหรือไม่ได้กด Mark done ค่าที่ `await Navigator.push` ได้กลับมาจะเป็น `null` ซึ่งโค้ดรับมือใน `lib/screens/home_screen.dart` บรรทัด 23 (`if (!mounted || task == null) return;`) และบรรทัด 32 (`if (!mounted || done != true) return;`) เพื่อไม่แก้ไขรายการและป้องกัน `setState()` หลังหน้าจอถูกปิดไปแล้ว

## Q3 · Lifecycle
log ของคุณแสดงลำดับอะไร (วาง log จริง) เพราะอะไร และแอปจริงควรบันทึกอะไรใน `onPause`?

ลำดับ log จริงที่ได้จาก `flutter test` (เคส `Lifecycle: log reads initState, paused, dispose` ใน `test/widget_test.dart` บรรทัด 162–165 และ stdout จากเทส Detail) คือ:
```text
Detail: initState
App: paused
Detail: dispose
```
เรียงลำดับนี้เพราะ `initState()` ทำงานครั้งเดียวตอน push หน้า `DetailScreen` เข้ามา จากนั้นเมื่อแอปไปอยู่เบื้องหลัง `AppLifecycleListener` จะเรียก `onPause` และเมื่อกด back ปิดหน้า `DetailScreen` ออกจาก stack ตัว `dispose()` จึงทำงานเป็นลำดับสุดท้าย ในแอปจริงควรใช้ `onPause` เพื่อบันทึกข้อมูลที่ผู้ใช้แก้ไขค้างไว้หรือสถานะล่าสุดลงเครื่อง/ฐานข้อมูล (เช่น ฉบับร่างข้อความ หรือความคืบหน้า) ก่อนแอปถูกพักการทำงาน

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + → พิมพ์ “Lab report” → Enter | แถวใหม่ “Lab report” สถานะ Open | ผ่านใน `flutter test` (`Normal: + then "Lab report" then Enter adds an Open row`): ออกจาก `AddScreen` กลับมา Home พบ `"Lab report"` และสถานะ `"Open"` ครบ 2 แถว |
| Boundary | + → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | ผ่านใน `flutter test` (`Boundary: only spaces then Enter stays on Add, adds nothing`): ยังอยู่หน้า `AddScreen` และเมื่อกด back มี `ListTile` เหลือ 1 แถวเท่าเดิม |
| Failure | + → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | ผ่านใน `flutter test` (`Failure: back arrow with nothing typed leaves list unchanged`): ไม่เกิด exception กลับมาหน้า Home และมีเฉพาะ `"Read T4 notes"` 1 แถว |
| Normal | แตะแถว → Mark done | แถวนั้นแสดง Done | ผ่านใน `flutter test` (`Normal: tap a row then Mark done shows Done`): แถวแสดง `"Done"` 1 แถว และไม่เหลือ `"Open"` |
| Lifecycle | เปิดแถว → ปุ่ม Home → เปิดแอปอีกครั้ง → back | initState → paused → dispose | ผ่านใน `flutter test` (`Lifecycle: log reads initState, paused, dispose`): log จริงเรียงตรงตาม `['Detail: initState', 'App: paused', 'Detail: dispose']` |

## การใช้ AI
ใช้ AI (Antigravity) ช่วยเขียนโค้ดตามขั้นตอน Lab L4, รัน `flutter analyze` และ `flutter test` เพื่อตรวจความถูกต้อง, รวมถึงช่วยเรียบเรียงคำตอบ Q1–Q3 และตารางทดสอบใน `answers.md` จากโค้ดและผลทดสอบจริง
