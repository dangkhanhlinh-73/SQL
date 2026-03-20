SELECT MaSinhVien,CONCAT(HoDem,' ',Ten)AS N'Họ Và Tên',NgaySinh, GioiTinh,MaLop
FROM SINHVIEN 
WHERE HoDem NOT LIKE N'Lê%' AND
      HoDem NOT lIKE N'Trần%' AND
	  HoDem NOT LIKE N'Võ%' AND
	  HoDem NOT LIKE N'Nguyễn%'