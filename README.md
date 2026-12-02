# COE67-332 · Mobile Application Development

- **Student:** สุพจน์ บำรุง (`67125013`)
- **Repository:** `https://github.com/Supot77/Lab-Mobile`

## โครงสร้างโฟลเดอร์ (Multi-Lab Monorepo)

```text
Mobile/
├── .gitignore              # กฎ ignore สำหรับทุกแลป Flutter
├── README.md               # คู่มือโครงสร้างและคำสั่งใช้งานซ้ำทุกแลป
├── docs/                   # ไฟล์ PDF ใบงานและเครื่องมือติดตั้ง (เก็บไว้ในเครื่อง ไม่ push)
├── scripts/
│   └── lab-env.ps1         # สคริปต์ช่วยเช็ค environment, เปิด emulator และรัน test
├── submissions/            # ไฟล์สำหรับแนบส่งใน Classroom (แยกตามแลป)
│   └── lab01/
├── lab01_profile/          # Lab L1 · Profile & StatefulWidget (เสร็จแล้ว)
└── lab02_grade/            # Lab L2 · ฟังก์ชันเกรด และ Responsive Layout
```

## วิธีเริ่มต้นแลปใหม่ใน Repo เดียวกัน

1. เช็ค environment และเปิด Android Emulator:
   ```powershell
   .\scripts\lab-env.ps1 -LaunchEmulator
   ```
2. แตกไฟล์ starter ของแลป (เช่น `L2_starter.zip`) ลงในโฟลเดอร์ของแลป (เช่น `lab02_grade\`)
3. เข้าไปในโฟลเดอร์แลปแล้วสร้างโครงสร้าง Flutter:
   ```powershell
   cd lab02_grade
   flutter create . --project-name lab02_grade --platforms=android,web --empty
   flutter pub get
   ```
4. ตรวจสอบด้วย:
   ```powershell
   flutter test
   flutter run
   ```
5. Commit และ Push จาก root (`D:\Mobile`) หรือภายในโฟลเดอร์แลปตาม Checkpoint ของใบงาน:
   ```powershell
   git status
   git add lab02_grade
   git commit -m "L2: starter"
   git push
   ```
