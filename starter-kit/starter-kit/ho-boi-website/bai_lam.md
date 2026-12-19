
# BÀI LÀM – HACKATHON 02  
  
- **Mã đề:** 01  
- **Họ tên:** Trần Đức Thiện 
- **Lớp:**  CNTT1
- **Link repository:**  
- **Hệ điều hành (Windows/macOS):**  Windown
  
## 4.2. Thao tác máy tính cơ bản bằng CLI  
  
### Các lệnh đã chạy  
  
```shell  
Hiển thị đường dẫn tuyệt đối: pwd
Liệt kê nội dung : ls -force
Di chuyển file : mv ghi_chu_ban_giao.txt docs/
Tạo thư mục backup trong thư mục gốc: ni backup
Sao chép file : mv data/ban_ve_thang_1.xlsx backup
Xoá file : rm temp_101.tmp
Đường dẫn tuyệt đối vào logs: cd logs
Liệt kê lội dung : ls
Quay lại lại thư mục gốc: cd ..


```  
  
### Kết quả liệt kê toàn bộ dự án (Windows: Get-ChildItem -Recurse -Force; macOS: ls -aR)  
  
```text  
(----        12/19/2026   9:19 AM                backup
d-----        12/19/2026   9:08 AM                data
d-----        12/19/2026   9:13 AM                docs
d-----        12/19/2026   9:06 AM                evidence
d-----        12/19/2026   9:08 AM                logs
d-----        12/19/2026   9:02 AM                web
------         11/3/2026   7:06 AM             74 .env
-a----        12/19/2026   9:09 AM           2646 bai_lam.md


    Directory: C:\Users\SingPC\Downloads\starter-kit\starter-kit\ho-boi-website\backup


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----         11/3/2026   7:06 AM           6106 ban_ve_thang_1.xlsx


    Directory: C:\Users\SingPC\Downloads\starter-kit\starter-kit\ho-boi-website\docs


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----         11/3/2026   7:06 AM            158 ghi_chu_ban_giao.txt


    Directory: C:\Users\SingPC\Downloads\starter-kit\starter-kit\ho-boi-website\logs


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----         11/3/2026   7:06 AM            972 visit.log


    Directory: C:\Users\SingPC\Downloads\starter-kit\starter-kit\ho-boi-website\web


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        12/19/2026   9:02 AM                images
------         11/3/2026   7:06 AM            574 app.js
------         11/3/2026   7:06 AM            507 index.html
------         11/3/2026   7:06 AM            460 style.css


    Directory: C:\Users\SingPC\Downloads\starter-kit\starter-kit\ho-boi-website\web\images


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
------         11/3/2026   7:06 AM           3061 logo-aquazone.png)  
  
```  
  
## 4.3. Lọc log truy cập website  
  
### a) Lệnh lọc các dòng status=500  
  
```shell  
a)Lọc các dòng chứa status=500:  Get-Content logs/visit.log | Select-String "status=500"
Ghi kết quả vào logs/loi_500 : logs/loi_500.txt

 
  
```  
  
### 2 dòng đầu tiên trong logs/loi_500.txt  
  
```text  
2026-01-28 08:24:34 POST /api/thanh-toan status=500
2026-01-28 08:28:45 POST /api/thanh-toan status=500

  
```  
  
### b) Lệnh đếm số dòng status=404 và kết quả  
  
```shell  
b)  Đếm số dòng chứa status=404 : et-Content logs/visit.log | Select-String "status=404" | Measure-object
  
```  
  
```text  

Count    : 4
Average  :
Sum      :
Maximum  :
Minimum  :
Property :
  
```  
  
## 4.4. Chạy script tong_hop (.ps1 hoặc .sh)  
  
### Lệnh chạy (Windows: nếu dùng Phụ lục 2 thì ghi cả 2 lệnh)  
  
```shell  
 Get-Content logs/visit.log | Select-String "status=404"
  Get-Content logs/visit.log | Select-String "status=500"
   
```  
  
### Nội dung file logs/tong_hop.txt  
  
```text  
=== BAO CAO SU CO WEBSITE ===
2026-01-28 08:07:39 GET /tin-tuc status=404
2026-01-28 08:13:01 GET /ve-cu status=404
2026-01-28 08:34:07 GET /images/be-boi-2.jpg status=404
2026-01-28 08:57:24 GET /khuyen-mai-he status=404
2026-01-28 08:24:34 POST /api/thanh-toan status=500
2026-01-28 08:28:45 POST /api/thanh-toan status=500
2026-01-28 08:37:18 POST /api/thanh-toan status=500
2026-01-28 08:42:40 POST /api/mua-ve status=500
2026-01-28 08:45:51 POST /api/thanh-toan status=500
2026-01-28 08:49:02 POST /api/mua-ve status=500
  
```  
  
## 4.5. README.md và bảo vệ thông tin bí mật  
  
> README.md, .gitignore và .env.example được chấm trực tiếp trên file ở gốc dự án. Đánh dấu `[x]` vào các mục đã làm để tự kiểm tra.  
  
- [x] README.md: Heading 1, mô tả có **in đậm** và *in nghiêng*, bảng, code block, task list, blockquote  
- [x] .gitignore có dòng `.env` (tên file đúng, không có đuôi .txt)  
- [x] .env.example có đủ tên biến, giá trị để trống (tên file đúng, không có đuôi .txt)  
  
## 4.6. Kiểm tra trang web bằng DevTools (F12) và báo cáo lỗi  
  
### Bảng lỗi  
  
| STT | Tab DevTools phát hiện lỗi | Tên file hoặc thông báo lỗi | Cách khắc phục |  
| --- | --- | --- | --- |  
| 1 |  |  |  |  
| 2 |  |  |  |  
  
> Ảnh chụp màn hình lưu trong thư mục `evidence/` (network.png, console.png).  
  
### Báo cáo lỗi gửi trưởng nhóm  
  
- **Context:**  
- **Expected:**  
- **Actual:**  
- **Log:**  
  
### Câu tìm kiếm Google  
  
```text  
(Ghi câu tìm kiếm vào đây – xoá dòng này)  
  
```  
  
## 4.7. Excel  
  
> Phần Excel được chấm trực tiếp trên file `data/ban_ve_thang_1.xlsx`, không cần ghi vào đây.



