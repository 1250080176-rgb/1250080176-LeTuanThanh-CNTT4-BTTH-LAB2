
 DROP TABLE PHANCONG;
DROP TABLE THANNHAN;
 DROP TABLE DEAN;
DROP TABLE DIADIEM_PHG;
DROP TABLE NHANVIEN;
DROP TABLE PHONGBAN;

-- =====================================================
-- 1. TẠO BẢNG PHONGBAN
-- =====================================================
CREATE TABLE PHONGBAN (
    MAPHG        NUMBER(2),
    TENPHG       NVARCHAR2(30),
    TRPHG        CHAR(9),
    NG_NHANCHUC  DATE,
    CONSTRAINT PK_PHONGBAN PRIMARY KEY (MAPHG),
    CONSTRAINT UQ_PHONGBAN_TENPHG UNIQUE (TENPHG)
);

-- =====================================================
-- 2. TẠO BẢNG NHANVIEN
-- =====================================================
CREATE TABLE NHANVIEN (
    MANV         CHAR(9),
    HONV         NVARCHAR2(15),
    TENLOT       NVARCHAR2(15),
    TENNV        NVARCHAR2(15),
    NGSINH       DATE,
    DCHI         NVARCHAR2(50),
    PHAI         NVARCHAR2(3),
    LUONG        NUMBER(10,2),
    MA_NQL       CHAR(9),
    PHG          NUMBER(2),
    CONSTRAINT PK_NHANVIEN PRIMARY KEY (MANV),
    CONSTRAINT FK_NHANVIEN_NQL FOREIGN KEY (MA_NQL)
        REFERENCES NHANVIEN(MANV),
    CONSTRAINT FK_NHANVIEN_PHG FOREIGN KEY (PHG)
        REFERENCES PHONGBAN(MAPHG)
);

-- =====================================================
-- 3. BỔ SUNG KHÓA NGOẠI TRƯỞNG PHÒNG CHO PHONGBAN
-- =====================================================
ALTER TABLE PHONGBAN
ADD CONSTRAINT FK_PHONGBAN_TRPHG
FOREIGN KEY (TRPHG)
REFERENCES NHANVIEN(MANV);

-- =====================================================
-- 4. TẠO BẢNG DIADIEM_PHG
-- =====================================================
CREATE TABLE DIADIEM_PHG (
    MAPHG        NUMBER(2),
    DIADIEM      NVARCHAR2(30),
    CONSTRAINT PK_DIADIEM_PHG PRIMARY KEY (MAPHG, DIADIEM),
    CONSTRAINT FK_DIADIEM_PHG_PHONGBAN FOREIGN KEY (MAPHG)
        REFERENCES PHONGBAN(MAPHG)
);

-- =====================================================
-- 5. TẠO BẢNG DEAN
-- =====================================================
CREATE TABLE DEAN (
    MADA         NUMBER(3),
    TENDA        NVARCHAR2(30),
    DDIEM_DA     NVARCHAR2(30),
    PHONG        NUMBER(2),
    CONSTRAINT PK_DEAN PRIMARY KEY (MADA),
    CONSTRAINT UQ_DEAN_TENDA UNIQUE (TENDA),
    CONSTRAINT FK_DEAN_PHONGBAN FOREIGN KEY (PHONG)
        REFERENCES PHONGBAN(MAPHG)
);

-- =====================================================
-- 6. TẠO BẢNG PHANCONG
-- =====================================================
CREATE TABLE PHANCONG (
    MA_NVIEN     CHAR(9),
    SODA         NUMBER(3),
    THOIGIAN     NUMBER(5,1),
    CONSTRAINT PK_PHANCONG PRIMARY KEY (MA_NVIEN, SODA),
    CONSTRAINT FK_PHANCONG_NHANVIEN FOREIGN KEY (MA_NVIEN)
        REFERENCES NHANVIEN(MANV),
    CONSTRAINT FK_PHANCONG_DEAN FOREIGN KEY (SODA)
        REFERENCES DEAN(MADA)
);

-- =====================================================
-- 7. TẠO BẢNG THANNHAN
-- =====================================================
CREATE TABLE THANNHAN (
    MA_NVIEN        CHAR(9),
    TENTN           NVARCHAR2(30),
    PHAI            NVARCHAR2(3),
    NGSINH          DATE,
    QUANHE          NVARCHAR2(20),
    CONSTRAINT PK_THANNHAN PRIMARY KEY (MA_NVIEN, TENTN),
    CONSTRAINT FK_THANNHAN_NHANVIEN FOREIGN KEY (MA_NVIEN)
        REFERENCES NHANVIEN(MANV)
);

-- =====================================================
-- 8. DỮ LIỆU MẪU BẢNG PHONGBAN
-- Tạm thời TRPHG để NULL trước, lát update sau
-- =====================================================
INSERT INTO PHONGBAN (MAPHG, TENPHG, TRPHG, NG_NHANCHUC)
VALUES (1, N'Quản lý', NULL, TO_DATE('01/01/2020','DD/MM/YYYY'));

INSERT INTO PHONGBAN (MAPHG, TENPHG, TRPHG, NG_NHANCHUC)
VALUES (2, N'Nghiên cứu', NULL, TO_DATE('15/03/2021','DD/MM/YYYY'));

INSERT INTO PHONGBAN (MAPHG, TENPHG, TRPHG, NG_NHANCHUC)
VALUES (3, N'Điều hành', NULL, TO_DATE('10/06/2019','DD/MM/YYYY'));

INSERT INTO PHONGBAN (MAPHG, TENPHG, TRPHG, NG_NHANCHUC)
VALUES (4, N'Kỹ thuật', NULL, TO_DATE('20/08/2022','DD/MM/YYYY'));

INSERT INTO PHONGBAN (MAPHG, TENPHG, TRPHG, NG_NHANCHUC)
VALUES (5, N'Nhân sự', NULL, TO_DATE('05/05/2020','DD/MM/YYYY'));

-- =====================================================
-- 9. DỮ LIỆU MẪU BẢNG NHANVIEN
-- =====================================================
INSERT INTO NHANVIEN
    (MANV, HONV, TENLOT, TENNV, NGSINH, DCHI, PHAI, LUONG, MA_NQL, PHG)
VALUES
    ('001', N'Lê', N'Văn', N'Nam', TO_DATE('12/02/1985','DD/MM/YYYY'),
     N'Cần Thơ', N'Nam', 25000000, NULL, 1);

INSERT INTO NHANVIEN
    (MANV, HONV, TENLOT, TENNV, NGSINH, DCHI, PHAI, LUONG, MA_NQL, PHG)
VALUES
    ('002', N'Trần', N'Thị', N'Hoa', TO_DATE('20/07/1990','DD/MM/YYYY'),
     N'Vĩnh Long', N'Nữ', 18000000, '001', 2);

INSERT INTO NHANVIEN
    (MANV, HONV, TENLOT, TENNV, NGSINH, DCHI, PHAI, LUONG, MA_NQL, PHG)
VALUES
    ('003', N'Nguyễn', N'Minh', N'Tuấn', TO_DATE('01/09/1988','DD/MM/YYYY'),
     N'Sóc Trăng', N'Nam', 17000000, '001', 3);

INSERT INTO NHANVIEN
    (MANV, HONV, TENLOT, TENNV, NGSINH, DCHI, PHAI, LUONG, MA_NQL, PHG)
VALUES
    ('004', N'Phạm', N'Ngọc', N'Lan', TO_DATE('11/11/1992','DD/MM/YYYY'),
     N'Cà Mau', N'Nữ', 16000000, '002', 4);

INSERT INTO NHANVIEN
    (MANV, HONV, TENLOT, TENNV, NGSINH, DCHI, PHAI, LUONG, MA_NQL, PHG)
VALUES
    ('005', N'Võ', N'Hoàng', N'Anh', TO_DATE('23/04/1991','DD/MM/YYYY'),
     N'An Giang', N'Nam', 15000000, '003', 5);

INSERT INTO NHANVIEN
    (MANV, HONV, TENLOT, TENNV, NGSINH, DCHI, PHAI, LUONG, MA_NQL, PHG)
VALUES
    ('006', N'Đặng', N'Thị', N'Mai', TO_DATE('14/12/1993','DD/MM/YYYY'),
     N'Kiên Giang', N'Nữ', 14000000, '002', 2);

-- =====================================================
-- 10. CẬP NHẬT TRƯỞNG PHÒNG
-- =====================================================
UPDATE PHONGBAN SET TRPHG = '001' WHERE MAPHG = 1;
UPDATE PHONGBAN SET TRPHG = '002' WHERE MAPHG = 2;
UPDATE PHONGBAN SET TRPHG = '003' WHERE MAPHG = 3;
UPDATE PHONGBAN SET TRPHG = '004' WHERE MAPHG = 4;
UPDATE PHONGBAN SET TRPHG = '005' WHERE MAPHG = 5;

-- =====================================================
-- 11. DỮ LIỆU MẪU BẢNG DIADIEM_PHG
-- =====================================================
INSERT INTO DIADIEM_PHG (MAPHG, DIADIEM) VALUES (1, N'Cần Thơ');
INSERT INTO DIADIEM_PHG (MAPHG, DIADIEM) VALUES (2, N'Hà Nội');
INSERT INTO DIADIEM_PHG (MAPHG, DIADIEM) VALUES (2, N'TP Hồ Chí Minh');
INSERT INTO DIADIEM_PHG (MAPHG, DIADIEM) VALUES (3, N'Đà Nẵng');
INSERT INTO DIADIEM_PHG (MAPHG, DIADIEM) VALUES (4, N'Bình Dương');
INSERT INTO DIADIEM_PHG (MAPHG, DIADIEM) VALUES (5, N'Cần Thơ');

-- =====================================================
-- 12. DỮ LIỆU MẪU BẢNG DEAN
-- =====================================================
INSERT INTO DEAN (MADA, TENDA, DDIEM_DA, PHONG)
VALUES (101, N'Quản lý nhân sự', N'Cần Thơ', 5);

INSERT INTO DEAN (MADA, TENDA, DDIEM_DA, PHONG)
VALUES (102, N'Hệ thống chấm công', N'Hà Nội', 2);

INSERT INTO DEAN (MADA, TENDA, DDIEM_DA, PHONG)
VALUES (103, N'Website công ty', N'TP Hồ Chí Minh', 4);

INSERT INTO DEAN (MADA, TENDA, DDIEM_DA, PHONG)
VALUES (104, N'Phần mềm kế toán', N'Đà Nẵng', 3);

INSERT INTO DEAN (MADA, TENDA, DDIEM_DA, PHONG)
VALUES (105, N'Ứng dụng nội bộ', N'Bình Dương', 4);

-- =====================================================
-- 13. DỮ LIỆU MẪU BẢNG PHANCONG
-- =====================================================
INSERT INTO PHANCONG (MA_NVIEN, SODA, THOIGIAN) VALUES ('001', 101, 10.0);
INSERT INTO PHANCONG (MA_NVIEN, SODA, THOIGIAN) VALUES ('002', 102, 20.5);
INSERT INTO PHANCONG (MA_NVIEN, SODA, THOIGIAN) VALUES ('003', 104, 15.0);
INSERT INTO PHANCONG (MA_NVIEN, SODA, THOIGIAN) VALUES ('004', 103, 18.0);
INSERT INTO PHANCONG (MA_NVIEN, SODA, THOIGIAN) VALUES ('005', 105, 22.0);
INSERT INTO PHANCONG (MA_NVIEN, SODA, THOIGIAN) VALUES ('006', 102, 12.5);
INSERT INTO PHANCONG (MA_NVIEN, SODA, THOIGIAN) VALUES ('004', 105, 8.0);

-- =====================================================
-- 14. DỮ LIỆU MẪU BẢNG THANNHAN
-- =====================================================
INSERT INTO THANNHAN (MA_NVIEN, TENTN, PHAI, NGSINH, QUANHE)
VALUES ('001', N'Hồng', N'Nữ', TO_DATE('15/05/1987','DD/MM/YYYY'), N'Vợ');

INSERT INTO THANNHAN (MA_NVIEN, TENTN, PHAI, NGSINH, QUANHE)
VALUES ('002', N'Minh', N'Nam', TO_DATE('10/10/2015','DD/MM/YYYY'), N'Con');

INSERT INTO THANNHAN (MA_NVIEN, TENTN, PHAI, NGSINH, QUANHE)
VALUES ('003', N'Lan', N'Nữ', TO_DATE('22/03/1990','DD/MM/YYYY'), N'Vợ');

INSERT INTO THANNHAN (MA_NVIEN, TENTN, PHAI, NGSINH, QUANHE)
VALUES ('004', N'An', N'Nam', TO_DATE('01/01/2018','DD/MM/YYYY'), N'Con');

INSERT INTO THANNHAN (MA_NVIEN, TENTN, PHAI, NGSINH, QUANHE)
VALUES ('005', N'Hương', N'Nữ', TO_DATE('09/09/1965','DD/MM/YYYY'), N'Mẹ');

INSERT INTO THANNHAN (MA_NVIEN, TENTN, PHAI, NGSINH, QUANHE)
VALUES ('006', N'Bình', N'Nam', TO_DATE('17/07/1962','DD/MM/YYYY'), N'Cha');

COMMIT;