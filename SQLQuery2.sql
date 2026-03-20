SELECT MaHang,TenHang,DonViTinh,Gia,ThoiGianBaoHanh 
FROM MatHang
wHERE ThoiGianBaoHanh>=24

SELECT MaHang,TenHang,Gia
FROM MatHang
WHERE Gia BETWEEN 400000 AND 1000000

SELECT MaHang,TenHang,Gia,ThoiGianBaoHanh,TenVietTat
FROM MatHang
WHERE MatHang LIKE ThoiGianBaoHanh = 24 AND NOT LIKE NULL 




