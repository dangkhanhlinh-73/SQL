 --4.1--

SELECT mahang, tenhang, donvitinh, MH.MaLoaiHang,tenloaihang,TenNhaSX,Gia,ThoiGianBaoHanh
FROM
	(MatHang MH
	INNER JOIN
	NhaSanXuat NSX
	ON MH.MaNhaSX = NSX.MaNhaSX) INNER JOIN LoaiHang LH ON MH.MaLoaiHang = LH.MaLoaiHang
WHERE ThoiGianBaoHanh >= 24

--4.2--

SELECT MaHang,MaLoaiHang,TenHang,TenNhaSX
FROM (MatHang M INNER JOIN NhaSanXuat N
ON M.MaNhaSX = N.MaNhaSX)
WHERE N.TenNhaSX LIKE N'Hãng máy tính IBM%'

--4.3--

SELECT mahang, tenhang, MH.MaLoaiHang,tenloaihang,TenNhaSX
FROM
(MatHang MH INNER JOIN NhaSanXuat NSX
ON MH.MaNhaSX = NSX.MaNhaSX) INNER JOIN LoaiHang LH 
ON MH.MaLoaiHang = LH.MaLoaiHang
WHERE TenLoaiHang LIKE N'Máy tính xách tay%'


 --4.4--

 SELECT MaKhachHang, TenKhachHang,DiaChiLienHe, TenTinh
 FROM KhachHang KH INNER JOIN TinhThanh TH
 ON KH.MaTinh = TH.MaTinh
 WHERE TenTinh LIKE N'Thừa Thiên Huế%' OR TenTinh LIKE N'Quảng Trị'

 --4.5--

 SELECT MaKhachHang,TenKhachHang,DiaChiLienHe,TenTinh,TenNhomKH
 FROM( KhachHang KH INNER JOIN TinhThanh TH
 ON KH.MaTinh=TH.MaTinh) INNER JOIN NhomKhachHang NKH
 ON KH.MaNhomKH=NKH.MaNhomKH
 WHERE TenNhomKH LIKE N' Đối tượng thường xuyên% '


--4.6--

SELECT MaKhachHang,TenKhachHang,DienThoai,NguoiLienHe,TenTinh
FROM KhachHang KH INNER JOIN TinhThanh TH
ON KH.MaTinh = TH.MaTinh
WHERE DienThoai LIke N'054%' AND DienThoai Like	N'%6' OR DienThoai Like N'%9'


--4.7--

SELECT SoChungTu,DienGiai,NgayLapChungTu,NgayGiaoHang,TenKhachHang
FROM ChungTuBanHang C INNER JOIN KhachHang KH
ON C.MaKhachHang = KH.MaKhachHang
WHERE TenKhachHang LIKE N'Trần Nguyên Phong%'

--4.8--

SELECT SoChungTu,NgayLapChungTu,TenKhachHang,NgayGiaoHang,TenTinh
FROM (ChungTuBanHang C INNER JOIN KhachHang KH
ON C.MaKhachHang = KH.MaKhachHang) INNER JOIN TinhThanh TH
ON KH.MaTinh = TH.MaTinh
WHERE SoChungTu = 'X1-002'

--4.9--

SELECT TenHang, MH.MaHang,Gia,SoLuong,
TenNhaSX,SoChungTu,SoLuong*Gia AS N'Số tiền phải trả'
FROM (MatHang MH INNER JOIN NhaSanXuat NSX
ON MH.MaNhaSX =NSX.MaNhaSX) INNER JOIN ChiTietChungTu CTCT
ON MH.MaHang = CTCT.MaHang
WHERE SoChungTu = 'X1-002'

--4.10--

SELECT MH.MaHang,TenHang,TenLoaiHang,TenNhaSX,TenKhachHang
FROM (MatHang MH INNER JOIN LoaiHang LH
ON MH.MaLoaiHang = LH.MaLoaiHang INNER JOIN NhaSanXuat NSX
ON MH.MaNhaSX = NSX.MaNhaSX INNER JOIN ChiTietChungTu CTCT
ON MH.MaHang = CTCT.MaHang INNER JOIN ChungTuBanHang CTBH
ON CTCT.SoChungTu= CTBH.SoChungTu)INNER JOIN KhachHang KH
ON CTBH.MaKhachHang = KH.MaKhachHang
WHERE TenKhachHang LIKE N'Nguyễn Hoàng hà'

--4.11--

SELECT  MH.MaHang, MH.TenHang, MH.MaLoaiHang, LH.TenLoaiHang, MH.ThoiGianBaoHanh, MH.Gia, KH.TenKhachHang
FROM (MatHang MH 
	 INNER JOIN LoaiHang LH ON LH.MaLoaiHang = MH.MaLoaiHang
	 INNER JOIN ChiTietChungTu CTCT ON MH.MaHang = CTCT.MaHang
	 INNER JOIN ChungTuBanHang CTBH ON CTBH.SoChungTu = CTCT.SoChungTu
	 INNER JOIN KhachHang KH ON KH.MaKhachHang = CTBH.MaKhachHang
	 INNER JOIN TinhThanh TT ON TT.MaTinh = KH.MaTinh)
WHERE TenTinh = N'Thừa Thiên Huế'

--4.12--
SELECT Tenkhachhang, KH.MaKhachHang, diachilienhe, dienthoai, tentinh,NgayGiaoHang
FROM KhachHang KH
	 INNER JOIN 
	 ChungTuBanHang CTBH ON KH.MaKhachHang = CTBH.MaKhachHang
	 INNER JOIN 
	 TinhThanh TT ON TT.MaTinh = KH.MaTinh
WHERE NgayGiaoHang >= '2010-11-01' AND NgayGiaoHang <= '2010-11-30'