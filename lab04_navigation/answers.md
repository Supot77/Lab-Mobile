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

ลำดับ log จริงที่ได้จาก Debug Console ขณะรันบน emulator (`Medium_Phone_API_37.0`) คือ:
```text
I/flutter ( 4389): Detail: initState
I/flutter ( 4389): App: paused
I/flutter ( 4389): Detail: dispose
```
เรียงลำดับนี้เพราะ `initState()` ทำงานครั้งเดียวตอน push หน้า `DetailScreen` เข้ามา จากนั้นเมื่อกดปุ่ม Home ให้แอปไปอยู่เบื้องหลัง `AppLifecycleListener` จะเรียก `onPause` และเมื่อเปิดแอปกลับมาแล้วกด back ปิดหน้า `DetailScreen` ออกจาก stack ตัว `dispose()` จึงทำงานเป็นลำดับสุดท้าย ในแอปจริงควรใช้ `onPause` เพื่อบันทึกข้อมูลที่ผู้ใช้แก้ไขค้างไว้หรือสถานะล่าสุดลงเครื่อง/ฐานข้อมูล (เช่น ฉบับร่างข้อความ หรือความคืบหน้า) ก่อนแอปถูกพักการทำงาน

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + → พิมพ์ “Lab report” → Enter | แถวใหม่ “Lab report” สถานะ Open | ทดสอบบน emulator (`Medium_Phone_API_37.0`) และ `flutter test` แล้ว: กลับมาหน้า Home แสดงแถวใหม่ `Lab report` สถานะ `Open` (รวมเป็น 2 แถว) |
| Boundary | + → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | ทดสอบบน emulator และ `flutter test` แล้ว: ยังค้างอยู่หน้า `Add · 67125013` ไม่มีรายการถูกเพิ่ม |
| Failure | + → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | ทดสอบบน emulator และ `flutter test` แล้ว: กลับมาหน้า Home ลิสต์ยังมี 2 แถวเท่าเดิม (`Read T4 notes`, `Lab report`) และไม่ crash |
| Normal | แตะแถว → Mark done | แถวนั้นแสดง Done | ทดสอบบน emulator และ `flutter test` แล้ว: แถว `Read T4 notes` เปลี่ยนสถานะจาก `Open` เป็น `Done` |
| Lifecycle | เปิดแถว → ปุ่ม Home → เปิดแอปอีกครั้ง → back | initState → paused → dispose | ทดสอบบน emulator (`Medium_Phone_API_37.0`) และ `flutter test` แล้ว: ได้ log จริงเรียงตาม `Detail: initState` → `App: paused` → `Detail: dispose` |

## การใช้ AI
ใช้ AI (Antigravity) ช่วยเขียนโค้ดตามขั้นตอน Lab L4, เปิด emulator และรัน `flutter analyze` / `flutter test` เพื่อตรวจความถูกต้อง, รวมถึงช่วยเรียบเรียงคำตอบ Q1–Q3 และตารางทดสอบใน `answers.md` จากโค้ดและผลทดสอบจริง
