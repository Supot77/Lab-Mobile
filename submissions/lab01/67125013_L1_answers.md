# Lab L1 · answers.md (TH)

ชื่อ-สกุล: สุพจน์ บำรุง
รหัสนักศึกษา: 67125013
ลิงก์ repo: https://github.com/Supot77/Lab01_profile

## Q1 · เครื่องมือ
คุณเจอปัญหาอะไรใน `flutter doctor` และใช้เครื่องมือหรือหน้าเอกสารทางการใดช่วยแก้? (ถ้าไม่มีปัญหา บอกว่าตรวจบรรทัดไหน และบรรทัดนั้นหมายถึงอะไร)

ไม่พบปัญหา (`No issues found!`) โดยตรวจบรรทัดสำคัญดังนี้:
- `[√] Flutter (Channel stable, 3.47.7, ...)` หมายถึง Flutter SDK ติดตั้งและพร้อมใช้งานใน PATH แล้ว
- `[√] Android toolchain - develop for Android devices (Android SDK version 36.0.0)` หมายถึง Android SDK และ license พร้อมสำหรับการ build และรันแอป Android
- `[√] Connected device` หมายถึงตรวจพบอุปกรณ์/emulator ที่พร้อมเชื่อมต่อสำหรับรันแอป

## Q2 · Reload
Likes เป็น 3 อยู่ `r` และ `R` ทำอะไรกับค่านี้ และเพราะอะไร?

- **Hot reload (`r`)**: ค่า `Likes` ยังคงเป็น `3` เหมือนเดิม เพราะ hot reload จะส่งโค้ดที่แก้ไขเข้าไปอัปเดตและเรียก `build()` ใหม่โดย **เก็บรักษา State object (`_HomePageState`) และค่าตัวแปร `_likes` ในหน่วยความจำไว้**
- **Hot restart (`R`)**: ค่า `Likes` รีเซ็ตกลับเป็น `0` เพราะ hot restart จะทำลาย widget tree และ State เดิมทั้งหมด แล้วเริ่มรันแอปใหม่ตั้งแต่ `main()` ทำให้ `_likes` ถูกกำหนดค่าเริ่มต้นเป็น `0` อีกครั้ง

## Q3 · โค้ดและ Git
ทำไม `_likes++` ต้องอยู่ใน `setState`? เลือก commit ของคุณหนึ่งครั้ง (วางข้อความ commit) แล้วบอกว่าเปลี่ยนอะไร

- `_likes++` ต้องอยู่ใน `setState(() => _likes++)` เพื่อแจ้งให้ Flutter framework ทราบว่าสถานะภายในของ `_HomePageState` เปลี่ยนแปลงแล้ว และจัดตารางเรียกเมธอด `build()` ใหม่เพื่อวาดหน้าจอให้แสดงค่า `Likes: $_likes` ล่าสุด (หากไม่เรียก `setState` ค่าตัวแปร `_likes` จะเปลี่ยนในหน่วยความจำ แต่ UI บนหน้าจอจะไม่อัปเดต)
- ตัวอย่าง commit: `"Add like counter with setState"` — เปลี่ยน `HomePage` จาก `StatelessWidget` เป็น `StatefulWidget` พร้อม `_HomePageState` ที่มีตัวแปร `int _likes = 0`, เมธอด `_like()` ที่เรียก `setState`, แสดงข้อความ `Text('Likes: $_likes')` และปุ่ม `FilledButton` สำหรับกด Like รวมถึงเปิดใช้งาน widget tests ใน `test/home_page_test.dart`

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | เปิดแอป | title มีรหัส ไอคอน ชื่อ “Likes: 0” | แสดง `Lab L1 · 67125013`, ไอคอนคน, `สุพจน์ บำรุง - 67125013`, `Likes: 0` และปุ่ม `Like` (ผ่านทั้งบน emulator และ `flutter test`) |
| Normal | กด Like หนึ่งครั้ง | “Likes: 1” | เปลี่ยนเป็น `Likes: 1` (ผ่าน) |
| Boundary | กด Like เร็ว ๆ 20 ครั้ง | “Likes: 20” ไม่มี error | แสดง `Likes: 20` ไม่มี exception หรือ error (`flutter test` ผ่าน) |
| Boundary | หมุนจอเป็นแนวนอน | ยังอยู่กลางจอ ไม่ overflow | ยังอยู่กลางจอ ไม่มี overflow (`flutter test` ขนาด 800x360 ผ่าน) |
| Reload | กด 3 ครั้ง แล้ว r แล้ว R | หลัง r ได้ 3 · หลัง R ได้ 0 | หลัง r ยังคง `Likes: 3` · หลัง R รีเซ็ตเป็น `Likes: 0` (ผ่าน) |
| Failure | ปิด emulator แล้ว `flutter run` | “No supported devices connected.” | แสดงข้อความแจ้งว่าไม่พบ Android emulator เชื่อมต่อ (พบเฉพาะ Windows/Chrome/Edge หรือแจ้งไม่มีอุปกรณ์ Android ที่เชื่อมต่อ) |

## การใช้ AI
ใช้ AI (Antigravity) ช่วยตรวจสอบสภาพแวดล้อม Flutter/Emulator, รันคำสั่งทดสอบ `flutter test`, ช่วยจัดทำโค้ดและเอกสารสรุปคำตอบตามขั้นตอนของ Lab L1 โดยผู้จัดทำได้ตรวจสอบโค้ด การทำงานบน emulator และคำตอบทั้งหมดด้วยตนเอง
