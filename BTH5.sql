--5.1--
SELECT LH.MaLoaiHang,TenLoaiHang,
COUNT (MH.Mahang)AS'số lượng mặt hàng'
FROM LoaiHang LH LEFT JOIN MatHang MH
ON  LH.MaLoaiHang = MH.MaLoaiHang
GROUP BY LH.MaLoaiHang,TenLoaiHang

--5.4--
SELECT MaKhachHang,NKH.MaNhomKH,
COUNT (KH.MaKhachHang)AS'Số lượng khách hàng'
FROM KhachHang KH LEFT JOIN NhomKhachHang NKH
ON KH.MaNhomKH =NKH.MaNhomKH
GROUP BY  MaKhachHang,NKH.MaNhomKH

--5.9--
SELECT MaHang,MaLoaiHang,TenHang,TenNhaSX,
COUNT (M.MaHang)
FROM (MatHang M  JOIN NhaSanXuat N
ON M.MaNhaSX = N.MaNhaSX)JOIN ChiTietChungTu CTCT
ON M.MaHang=CTCT.
WHERE N.TenNhaSX LIKE N'Hãng máy tính IBM%'
GROUP BY MaHang,MaLoaiHang,TenHang,TenNhaSX
--5.19--
SELECT*FROM KhachHang KH INNER JOIN TinhThanh TT
ON KH.MaTinh =TT.MaTinh
WHERE TT.MaTinh =( SELECT MaTinh 
FROM KhachHang
WHERE TenKhachHang = N'Trần Nguyên Phong');

--5.21--
SELECT 
FROM 
GROUP BY TenLoaiHang
ORDER BY TongSoLuong DESC
