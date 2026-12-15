# Page Connection (วิชา 953464 Mobile App Dev, Flutter)

ส่งต่องานจาก Claude Code ใน terminal (2026-12-15) ให้ Claude ใน VS Code ทำต่อ

## โจทย์
สไลด์ `../../lecture/Page Connection.pdf` (14 หน้า, อ. Pattama Longani)
1. สร้าง flutter app, แก้ main.dart, สร้าง secondpage.dart, thirdpage.dart (หน้า 2)
2. ปุ่มไปหน้า 2 ด้วย `Navigator.push` (หน้า 3)
3. Exercise 1: ปุ่มไปหน้า 3 โดยไม่ใช้ arrow function (หน้า 4)
4. Exercise 2: หน้า 2 ลิงก์ไปหน้าหลักและหน้า 3, หน้า 3 ลิงก์ไปหน้าหลักและหน้า 2 (หน้า 5)
5. ปุ่ม Go Back ด้วย `Navigator.pop` ทุกหน้า (หน้า 6), `.then` พิมพ์ข้อความตอนกลับมา (หน้า 7)
6. ส่งข้อมูลผ่าน constructor: StatefulWidget ใช้ `widget.x` (หน้า 8-11), StatelessWidget หน้า 4 `ForthPage(telephonenumber: 444444)` (หน้า 12-14)

## 2026-12-15: ผู้ใช้ขอย้อนไปเริ่มทำเองตั้งแต่ปุ่มแรก
`lib/` ตอนนี้มีแค่สไลด์หน้า 2: main.dart (Text "Main Page"), secondpage.dart, thirdpage.dart แบบ Scaffold + Text ไม่มีปุ่ม ไม่มีพารามิเตอร์
โค้ดเต็มด้านล่างย้ายไปไว้ที่ `_backup_full/` ใช้เป็นเฉลยตอนสอน อย่าก๊อปให้ผู้ใช้ทั้งก้อน

## (เวอร์ชันเต็มใน _backup_full/) เขียนโค้ดครบทุกข้อแล้ว แต่ยังไม่ได้รันดูบนจอ
- `lib/main.dart`: หน้าหลัก "Page Connection" มีปุ่มไปหน้า 2 (arrow + `.then`), หน้า 3 (ไม่ใช้ arrow, Exercise 1), หน้า 4
- `lib/secondpage.dart`: `SecondPage(studentid)` StatefulWidget, ปุ่ม Main / Third / Back
- `lib/thirdpage.dart`: `Thirdpage(num, text, boolean)` StatefulWidget, ปุ่ม Main / Second / Back
- `lib/forthpage.dart`: `ForthPage(telephonenumber)` StatelessWidget, ปุ่ม Back
- ปุ่ม "Go to Main Page" ใช้ `Navigator.popUntil(context, (route) => route.isFirst)` เพราะโค้ดส่วนนี้ในสไลด์ถูกตัดหาย ถ้าอาจารย์ใช้ push MyHomePage ให้เปลี่ยนตาม
- ชื่อ `Thirdpage` และ `ForthPage` สะกดตามสไลด์ (ไม่ใช่ `ThirdPage` / `FourthPage`)
- `flutter analyze`: เหลือแค่ info `avoid_print` 3 จุด (`print` มาจากสไลด์ ไม่ต้องแก้)
- `test/widget_test.dart` ยังเป็นเทสต์ counter ของ template ถ้ารัน `flutter test` จะไม่ผ่าน ถ้าผู้ใช้ไม่ได้ขอก็ไม่ต้องแตะ
- import ใช้ `package:material_ui/material_ui.dart` ตาม template ของ Flutter รุ่นนี้ (ถ้าใช้ `flutter/material.dart` จะมีเตือนว่า deprecated)

## งานที่เหลือ
1. รัน `flutter run -d chrome` (หรือรันบน emulator `Medium_Phone`) แล้วกดทดสอบทุกปุ่ม ดูว่า `.then` พิมพ์ "Back from Page N to Main Page" ใน terminal
2. ถ้ามีการบ้านหรือ assignment ใน Mango ให้ทำตามแบบงานก่อนหน้า: git repo สาธารณะ + PDF ภาพหน้าจอ ใส่ชื่อผู้ใช้คนเดียว ไม่ใส่บรรทัด Co-Authored-By ของ Claude ใน commit

## วิธีทำงานกับผู้ใช้
- ผู้ใช้เป็นนักศึกษา อธิบายเป็นภาษาไทย ใช้ศัพท์เทคนิคภาษาอังกฤษได้
- ให้สอน ไม่ใช่ทำแทน ยกเว้นผู้ใช้สั่งให้ทำ ("ทำให้เลย", "แก้ให้เลย")
- ให้ทีละขั้น ครั้งละคำสั่งเดียว บอกว่าคำสั่งนั้นทำอะไร แล้วรอผู้ใช้ตอบว่า "เสร็จ"
- ตอนรันแอป: `r` = hot reload, `R` = restart, `q` = ออก ถ้าหน้าไม่อัปเดต ให้กด Ctrl+Shift+R ใน Chrome
- ถ้า emulator จอดำ ให้ cold boot: `adb emu kill` แล้ว `emulator -avd Medium_Phone -no-snapshot-load` (adb อยู่ที่ `D:\App\SDK\platform-tools\adb.exe`)
