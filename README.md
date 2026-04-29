## 📱 Thai Hotline App
แอปพลิเคชันรวมเบอร์สายด่วนในประเทศไทย (Thai Hotline) ช่วยให้ผู้ใช้สามารถค้นหาและโทรออกไปยังหน่วยงานสำคัญได้อย่างรวดเร็ว เช่น เหตุฉุกเฉิน การแพทย์ การจราจร และบริการภาครัฐ

### 🔹 Flow 1: Splash Screen
- หน้าเริ่มต้นของแอป
- แสดงชื่อแอป **THAI HOTLINE APP**
- มี Loading (Progress Indicator)
- หน่วงเวลา 3 วินาที แล้วไปหน้า Home
➡️ ไปยังหน้า Home

### 🔹 Flow 2: Home (หน้าหลัก)
- แสดงหมวดหมู่ของสายด่วน เช่น:
  - 🚨 เหตุฉุกเฉิน
  - 🏥 การแพทย์
  - 🚗 การจราจร
  - 🏛️ บริการภาครัฐ
- ผู้ใช้เลือกหมวดเพื่อดูรายละเอียด
➡️ ไปยังหน้า Sub Home

### 🔹 Flow 3: Sub Home (รายการเบอร์โทร)
- แสดงรายการเบอร์โทรตามหมวดหมู่
- ข้อมูลที่แสดง:
  - ชื่อหน่วยงาน
  - เบอร์โทรศัพท์
- มีปุ่ม 📞 สำหรับโทรออกทันที (Call)

### 🔹 Flow 4: About Page
- แสดงข้อมูลเกี่ยวกับแอป
- ข้อมูลผู้พัฒนา
- เวอร์ชันของแอป

### 🔹 Flow 5: Navigation
- ใช้ Bottom Navigation Bar / Menu
- ใช้สำหรับเปลี่ยนหน้า:
  - Home
  - หมวดหมู่
  - About

## 🛠️ Features
- 📞 โทรออกได้ทันทีด้วยการกดปุ่ม
- 📂 แบ่งหมวดหมู่ชัดเจน
- ⚡ ใช้งานง่ายและรวดเร็ว
- 🎨 UI เรียบง่าย เหมาะกับทุกวัย

## 📱 Screenshots
<img width="250" alt="localhost_60486_(iPhone 12 Pro)" src="https://github.com/user-attachments/assets/db37e3df-ee8c-43a4-af9d-2cfe738672e0" />
<img width="250" alt="localhost_60486_(iPhone 12 Pro) (1)" src="https://github.com/user-attachments/assets/211cd01f-ce5d-437c-952c-8d4d5c5e8413" />
<img width="250" alt="localhost_60486_(iPhone 12 Pro) (2)" src="https://github.com/user-attachments/assets/684586f9-404a-4152-ae06-422074c2eacc" />
<img width="250" alt="localhost_60486_(iPhone 12 Pro) (3)" src="https://github.com/user-attachments/assets/acefe2da-7b6d-456c-a532-e7eedae455e9" />
<img width="250" alt="localhost_60486_(iPhone 12 Pro) (4)" src="https://github.com/user-attachments/assets/a91c4265-3e5e-4f75-a185-0f5c82fa5793" />


## ▶️ วิธีใช้งาน
- flutter pub get
- flutter run
