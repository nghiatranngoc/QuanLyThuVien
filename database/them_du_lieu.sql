USE HeThongQuanLyThuVien;

SET FOREIGN_KEY_CHECKS = 0;

-- 0. Làm sạch dữ liệu cũ (chạy lại bao nhiêu lần cũng không lỗi trùng khóa)
TRUNCATE TABLE chitietPhieuMuon;
TRUNCATE TABLE phieuMuon;
TRUNCATE TABLE sach_tacgia;
TRUNCATE TABLE sach;
TRUNCATE TABLE tacGia;
TRUNCATE TABLE sinhVien;
-- Chỉ xóa 5 tài khoản test, giữ lại tài khoản quản lý
DELETE FROM TaiKhoan WHERE maTaiKhoan IN ('TK0001', 'TK0002', 'TK0003', 'TK0004', 'TK0005');

-- 1. Tài khoản
INSERT INTO TaiKhoan (maTaiKhoan, userName, password, role) VALUES
('TK0001', 'CNTT0001', '1234567', 'STUDENT'),
('TK0002', 'CNTT0002', '1234567', 'STUDENT'),
('TK0003', 'CNTT0003', '1234567', 'STUDENT'),
('TK0004', 'CNTT0004', '1234567', 'STUDENT'),
('TK0005', 'CNTT0005', '1234567', 'STUDENT');

-- 2. Sinh viên
INSERT INTO sinhVien (maSinhVien, ho, ten, ngaySinh, gioiTinh, email, sdt, lop, khoa, maTaiKhoan) VALUES
('CNTT0001', 'Đào Hữu', 'Dương', '2004-08-23', 'NAM', 'duong.dao@ptit.edu.vn', '0912345671', 'D24CQCN01-N', 'Công Nghệ Thông Tin', 'TK0001'),
('CNTT0002', 'Nguyễn Văn', 'Minh', '2004-03-15', 'NAM', 'minh.nguyen@ptit.edu.vn', '0912345672', 'D24CQCN01-N', 'Công Nghệ Thông Tin', 'TK0002'),
('CNTT0003', 'Trần Thị Mai', 'Anh', '2005-11-20', 'NU', 'anh.tran@ptit.edu.vn', '0912345673', 'D24CQCN01-N', 'Công Nghệ Thông Tin', 'TK0003'),
('CNTT0004', 'Lê Quỳnh', 'Hoa', '2004-05-10', 'NU', 'hoa.le@ptit.edu.vn', '0912345674', 'D24CQCN02-N', 'Công Nghệ Thông Tin', 'TK0004'),
('CNTT0005', 'Phạm Thành', 'Nam', '2003-09-02', 'NAM', 'nam.pham@ptit.edu.vn', '0912345675', 'D24CQCN02-N', 'Công Nghệ Thông Tin', 'TK0005');

-- 3. Tác giả
INSERT INTO tacGia (maTacGia, ho, ten) VALUES
('TG0001', 'Nguyễn Nhật', 'Ánh'),
('TG0002', 'Robert C.', 'Martin'),
('TG0003', 'Erich', 'Gamma'),
('TG0004', 'Richard', 'Helm'),
('TG0005', 'Dale', 'Carnegie'),
('TG0006', 'Paulo', 'Coelho'),
('TG0007', 'Yuval Noah', 'Harari');

-- 4. Sách
INSERT INTO sach (maSach, tenSach, nhaXuatBan, namXuatBan, giaTri, soLuong, trangThai, maTheLoai) VALUES
('TNNS0001', 'Mắt Biếc', 'NXB Trẻ', 2019, 110000.00, 5, 'BINH_THUONG', 'TL0022'),
('TNNS0002', 'Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'NXB Trẻ', 2018, 95000.00, 4, 'BINH_THUONG', 'TL0022'),
('TNNS0003', 'Clean Code (Mã Sạch)', 'NXB Thông Tin & Truyền Thông', 2020, 250000.00, 3, 'BINH_THUONG', 'TL0008'),
('TNNS0004', 'Design Patterns: Mẫu Thiết Kế Phần Mềm', 'Addison-Wesley', 2016, 320000.00, 2, 'BINH_THUONG', 'TL0008'),
('TNNS0005', 'Đắc Nhân Tâm', 'NXB Tổng hợp TP.HCM', 2021, 86000.00, 10, 'BINH_THUONG', 'TL0037'),
('TNNS0006', 'Nhà Giả Kim', 'NXB Hội Nhà Văn', 2020, 79000.00, 6, 'BINH_THUONG', 'TL0020'),
('TNNS0007', 'Sapiens: Lược Sử Loài Người', 'NXB Tri Thức', 2021, 185000.00, 4, 'BINH_THUONG', 'TL0017'),
('TNNS0008', 'Lập Trình Java Căn Bản Đến Nâng Cao', 'NXB Bách Khoa', 2022, 140000.00, 7, 'BINH_THUONG', 'TL0003'),
('TNNS0009', 'Hệ Cơ Sở Dữ Liệu Quan Hệ & SQL', 'NXB Khoa Học Kỹ Thuật', 2023, 160000.00, 5, 'BINH_THUONG', 'TL0005');

-- 5. Sách - Tác giả
INSERT INTO sach_tacgia (maSach, maTacGia) VALUES
('TNNS0001', 'TG0001'),
('TNNS0002', 'TG0001'),
('TNNS0003', 'TG0002'),
('TNNS0004', 'TG0003'),
('TNNS0004', 'TG0004'),
('TNNS0005', 'TG0005'),
('TNNS0006', 'TG0006'),
('TNNS0007', 'TG0007'),
('TNNS0008', 'TG0002'),
('TNNS0009', 'TG0003');

-- 6. Phiếu mượn
INSERT INTO phieuMuon (maPhieu, ngayMuon, maSinhVien) VALUES
('PM00000001', '2026-03-01', 'CNTT0001'),
('PM00000002', '2026-03-05', 'CNTT0002'),
('PM00000003', '2026-03-10', 'CNTT0003'),
('PM00000004', '2026-03-15', 'CNTT0001'),
('PM00000005', '2026-03-20', 'CNTT0004'),
('PM00000006', '2026-04-01', 'CNTT0005');

-- 7. Chi tiết phiếu mượn
INSERT INTO chitietPhieuMuon (maPhieu, maSach, hanTra, ngayTra, tinhTrang, tienPhat) VALUES
('PM00000001', 'TNNS0003', '2026-03-15', '2026-03-14', 'DUNG_HAN', 0.00),
('PM00000001', 'TNNS0004', '2026-03-15', '2026-03-18', 'QUA_HAN', 15000.00),
('PM00000002', 'TNNS0001', '2026-03-19', '2026-03-18', 'DUNG_HAN', 0.00),
('PM00000003', 'TNNS0005', '2026-03-24', NULL, 'CHUA_TRA', 0.00),
('PM00000004', 'TNNS0006', '2026-03-29', '2026-04-05', 'QUA_HAN', 35000.00),
('PM00000004', 'TNNS0002', '2026-12-15', NULL, 'CHUA_TRA', 0.00),
('PM00000005', 'TNNS0007', '2026-04-03', '2026-04-02', 'DUNG_HAN', 0.00),
('PM00000006', 'TNNS0008', '2026-12-20', NULL, 'CHUA_TRA', 0.00);

SET FOREIGN_KEY_CHECKS = 1;