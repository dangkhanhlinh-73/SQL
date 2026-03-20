--1--
SELECT TenNganh,TenDonVi
FROM NganhDaoTao NDT INNER JOIN DonVi DV
ON NDT.MaDonVi= DV.MaDonVi
--2--
SELECT TenNganh,TenDonVi, TenHocPhan
FROM (NganhDaoTao NDT INNER JOIN DonVi DV
ON NDT.MaDonVi= DV.MaDonVi) 
INNER JOIN HocPhan HP
ON DV.MaDonVi= HP.MaDonVi
WHERE TenDonVi = N'khoa tiếng anh'
--3--
SELECT  TenNganh,NamTuyenSinh
FROM (NganhDaoTao NDT INNER JOIN KhoaHoc_NganhDaoTao KHNDT
ON NDT.MaNganh= KHNDT.MaNganh) INNER JOIN KhoaHoc KH
ON KHNDT.MaKhoaHoc = KH.MaKhoaHoc
WHERE NamTuyenSinh >= '2010' OR NamTuyenSinh= '2014'
--4--
SELECT MaSinhVien,CONCAT (Ten,' ',HoDem) AS 'Họ Tên',GioiTinh,NgaySinh,NoiSinh ,TenNganh,NamTuyenSinh
FROM (NganhDaoTao NDT INNER JOIN KhoaHoc_NganhDaoTao KHNDT
ON NDT.MaNganh= KHNDT.MaNganh INNER JOIN SinhVien SV
ON KHNDT.MaNganh=SV.MaNganh)inner join KhoaHoc kh
ON KHNDT.MaKhoaHoc=kh.MaKhoaHoc
WHERE TenNganh LIKE N'tiếng anh' AND NamTuyenSinh='2013'
ORDER BY Ten,HoDem
--5--
SELECT HoDem,ten
FROM SinhVien
WHERE tenlo  = 'Đọc 5 - Nhóm 13' AND hocky = 1 AND namhoc = '2014-2015'
ORDER BY ho, ten;
