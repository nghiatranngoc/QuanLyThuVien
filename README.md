# QuanLyThuVien

Đồ án quản lý thư viện viết bằng Java kết nối MySQL.

Video demo: [Xem trên Google Drive](https://drive.google.com/file/d/1w5M3drif_9DW-ETpe11F9rUhElJ1lhjT/view?usp=sharing)

## Công nghệ
- Java
- MySQL (kết nối qua JDBC)

## Cấu trúc thư mục
- `database/`: file SQL tạo cơ sở dữ liệu và dữ liệu mẫu
- `lib/`: thư viện JDBC
- `src/`: mã nguồn chương trình
- `db.properties`: cấu hình kết nối cơ sở dữ liệu

## Cách chạy
1. Import file SQL trong thư mục `database/` vào MySQL.
2. Sửa thông tin kết nối trong `db.properties` cho đúng với máy của bạn.
3. Mở project bằng VS Code, chạy file `Main` trong thư mục `src/`.
