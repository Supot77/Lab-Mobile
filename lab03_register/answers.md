# Lab L3 · answers.md (TH)

ชื่อ-สกุล: สุพจน์ บำรุง
รหัสนักศึกษา: 67125013
ลิงก์ repo: https://github.com/Supot77/Lab-Mobile

## Q1 · Requirement → โค้ด
เลือก AC หนึ่งข้อจาก AC3–AC5 ชี้บรรทัดใน `validators.dart` ที่ทำให้ผ่าน และบอกว่า test ใด (ชื่อ test หรือแถวในตาราง) ตรวจ AC นั้น ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี” ต้องแก้ตรงไหน?

เลือก **AC3** โดยใน `lib/validators.dart` ฟังก์ชัน `validateStudentId` (บรรทัด 20–26) มีเงื่อนไขบรรทัด 23 (`if (!_digits.hasMatch(text)) return 'Digits only';`) สำหรับตรวจว่าเป็นตัวเลขเท่านั้น และบรรทัด 24 (`if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';`) สำหรับตรวจความยาว 7–10 หลัก
ตัวที่ตรวจ AC3 คือ unit test ชื่อ `AC3: student ID with a letter is Digits only` และ `AC3: 6 and 11 digits are rejected, 7 and 10 are OK` ใน `test/validators_test.dart` (บรรทัด 22–32), widget test ชื่อ `AC3: student ID errors` ใน `test/register_page_test.dart` (บรรทัด 49–57) และแถว AC3 ในตารางทดสอบด้านล่าง
ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี” ต้องแก้เงื่อนไขบรรทัด 24 ใน `lib/validators.dart` จาก `if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';` เป็น `if (text.length != 8) return 'Must be 8 digits';` และแก้ข้อความที่คาดหวังใน test ให้ตรงกัน

## Q2 · Event flow
ไล่ตั้งแต่กด Register จนเห็น SnackBar มีอะไรทำงานตามลำดับ? ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง SnackBar ไม่ต้อง?

เมื่อกดปุ่ม `FilledButton` (`lib/main.dart` บรรทัด 97) จะเรียก `onPressed: _register` ซึ่งเข้าไปทำงานใน `_register()` (บรรทัด 106–117) ตามลำดับดังนี้:
1. บรรทัด 107 เรียก `_formKey.currentState!.validate()` เพื่อรัน validator ของ `TextFormField` ทั้ง 4 ช่อง (บรรทัด 76–95) ถ้ามีช่องใดคืนข้อความ error จะหยุดและ `return` ทันทีโดยไม่เพิ่มตัวนับ
2. เมื่อผ่านทุกช่อง บรรทัด 108–109 อ่านค่า `name` และ `id` พร้อม `.text.trim()` เพื่อตัดช่องว่างหัวท้าย
3. บรรทัด 110 เรียก `setState(() => _count++)` เพื่อเพิ่มค่า `_count` และสั่งให้ `build()` ทำงานใหม่ ทำให้ `Text('Registered: $_count')` (บรรทัด 99) เปลี่ยนตัวเลขบนหน้าจอ
4. บรรทัด 111–113 เรียก `ScaffoldMessenger.of(context).showSnackBar(...)` แสดง SnackBar ข้อความ `'Registered: $name ($id)'` และบรรทัด 114–116 วนลูปล้างข้อความใน controller ทั้ง 4 ช่องด้วย `c.clear()`

เหตุผลที่ `_count++` ต้องอยู่ใน `setState` เพราะ `_count` เป็นตัวแปร state ที่ถูกนำไปสร้าง `Text('Registered: $_count')` ใน `build()` (บรรทัด 99) จึงต้องแจ้ง Flutter ให้ rebuild UI ใหม่เพื่อให้เลขบนจอเปลี่ยนตาม ส่วนการแสดง SnackBar เป็นการสั่ง `ScaffoldMessenger` ให้แสดงแถบแจ้งเตือนชั่วคราวบน `Scaffold` โดยไม่ได้เปลี่ยนตัวแปร state ที่ใช้ใน `build()` จึงไม่ต้องเรียกผ่าน `setState`

## Q3 · ลำดับการตรวจและค่าขอบ
ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้? เลือกค่าขอบ 2 ค่าของ Year และ 2 ค่าของ Student ID ที่คุณทดสอบ แล้วบอกว่าทำไมเลือกค่านั้น

`validateStudentId` (`lib/validators.dart` บรรทัด 20–26) ตรวจตามลำดับ ว่าง (บรรทัด 22) → ตัวเลข (บรรทัด 23) → ความยาว (บรรทัด 24) เพื่อรายงานสาเหตุพื้นฐานที่สุดก่อน ถ้าผู้ใช้ยังไม่ได้กรอกเลยต้องได้ `'Required'` แทนที่จะได้ `'Digits only'` หรือ `'Must be 7–10 digits'` และถ้ากรอกมีตัวอักษรปน (เช่น `6a1234` ซึ่งมี 6 ตัวอักษร) การตรวจตัวเลขก่อนทำให้ผู้ใช้เห็น `'Digits only'` ทันทีแทนที่จะหลงไปแก้แค่ความยาว
ค่าขอบที่เลือกทดสอบ:
- **Year (ช่วงที่รับคือ 1–8):** เลือก `0` และ `8` (รวมถึง `9`) เพราะ `0` กับ `1` เป็นรอยต่อขอบล่าง และ `8` กับ `9` เป็นรอยต่อขอบบน เพื่อเช็กทั้งค่าที่อยู่นอกช่วงพอดีและค่าสุดท้ายที่ยังรับได้
- **Student ID (ช่วงที่รับคือ 7–10 หลัก):** เลือก `61234` / `661234` (น้อยกว่า 7 หลัก) และ `6612345` (7 หลัก) รวมถึง `6612345678` (10 หลัก) กับ `66123456789` (11 หลัก) ใน unit test เพื่อตรวจสอบขอบล่างและขอบบนว่าไม่เกิดข้อผิดพลาดแบบ off-by-one

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| AC1 | ทุกช่องว่าง กด Register | “Required” 4 ช่อง ไม่มี SnackBar | บน emulator (`Medium_Phone_API_37.0`) ช่อง Name, Student ID, Email, Year แสดง `Required` สีแดงครบ 4 ช่อง ไม่มี SnackBar ตัวนับเป็น `Registered: 0` |
| AC2 | Name “  Nok  ” ช่องอื่นถูก | SnackBar “Registered: Nok (6612345)” | ใน `flutter test` (`AC2 + AC6`) ผ่านด้วย `Registered: Nok (6612345)` และบน emulator ทดสอบกรอกผ่านขึ้น SnackBar `Registered: Nok Lek (6612345)` |
| AC3 | Student ID “66a2345” | “Digits only” | ทดสอบบน emulator ด้วย `6a1234` แสดง `Digits only` สีแดงใต้ช่อง Student ID (และ `66a2345` ผ่านใน `flutter test`) |
| AC3 | Student ID “661234” (6 หลัก) | “Must be 7–10 digits” | ทดสอบบน emulator ด้วย `61234` (5 หลัก) แสดง `Must be 7–10 digits` สีแดงใต้ช่อง Student ID (และ `661234` ผ่านใน `flutter test`) |
| AC4 | Email “nok@mail” | “Invalid email” | ทดสอบบน emulator ด้วย `nok@mail` และ `Nok@gmail` แสดง `Invalid email` สีแดงใต้ช่อง Email |
| AC5 | Year 0 แล้ว 9 | “Must be 1–8” ทั้งสองค่า | ทดสอบบน emulator ทั้ง `0` และ `9` แสดง `Must be 1–8` สีแดงใต้ช่อง Year ทั้งสองค่า |
| AC5 | Year 1 แล้ว 8 | ผ่าน ไม่มี error | ทดสอบ `8` บน emulator ผ่าน ไม่มีข้อความ error ใต้ช่อง Year (และทั้ง `1` และ `8` ผ่านใน `flutter test`) |
| AC6 | กรอกถูกทุกช่อง กด Register | SnackBar ช่องว่างหมด “Registered: 1” | บน emulator ช่องทั้ง 4 ช่องถูกล้างว่างหมด ตัวนับเปลี่ยนเป็น `Registered: 1` และแสดง SnackBar `Registered: Nok Lek (6612345)` |

## การใช้ AI
ใช้ AI (Antigravity) ช่วยอธิบายขั้นตอนการทำแลป แนะนำการจัดโครงสร้างคำตอบ Q1–Q3 จากโค้ดและผลทดสอบจริง รวมถึงตรวจสอบโค้ดและรันชุดทดสอบ (`flutter test`, `flutter analyze`)
