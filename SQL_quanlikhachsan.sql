create database quanlikhachsan
use quanlikhachsan

create table phong
(maph varchar (20) primary key,
loaiph varchar(20),
dt float,
giaph float)

create table khachhang
(makh varchar (20) primary key,
tenkh varchar(20),
dthoai varchar (20),
diachi varchar(20))

create table thuephong
(mahd varchar(20) primary key,
makh varchar(20) foreign key references khachhang (makh),
ngbd date)

create table ctthuephong
(mahd varchar (20) foreign key references thuephong (mahd),
maph varchar (20) foreign key references phong(maph),
ngkt date, 
thanhtien float,
primary key(mahd,maph))

insert into phong values 
('P01','tro','12',3000),
('P02','trung cu','30',10000),
('P03','khach san','20',7000),
('P04','nha','40',15000),
('P05','nha nghi ','12',3000)

insert into khachhang values
('KK01','Dinh viet',0199999,'Thanh hoa'),
('KK02','Mai linh',0188888,'Thanh hoa'),
('KK03','Nguyen thu',0177777,'Ha noi'),
('KK04','Duc tuan',01666666,'Bac ninh'),
('KK05','Thai thanh',0155555,'Ca mau')

insert into thuephong values 
('HD01','KK01','2025-03-12'),
('HD02','KK03','2025-03-23'),
('HD03','KK02','2025-04-01'),
('HD04','KK01','2025-04-02'),
('HD05','KK05','2025-03-12')

insert into ctthuephong values
('HD01','P02','2025-04-04',20000),
('HD02','P03','2025-04-05',15000),
('HD04','P05','2025-04-09',30000),
('HD05','P02','2025-04-02',10000),
('HD01','P01','2025-04-10',20000)

--1,Hiển thị tên khách hàng thuê phòng trong hợp đồng có mã ‘HD05’
select tenkh,thuephong.mahd
from khachhang,thuephong
where  khachhang.makh = thuephong.makh
and thuephong.mahd = 'Hd05'

--2.Khách hang dinh viet  đã thuê bao nhiêu phòng
select tenkh,count(*) as tongsophong
from khachhang
join thuephong on khachhang.makh = thuephong.makh
join ctthuephong on ctthuephong.mahd = thuephong.mahd
where tenkh = 'dinh viet'
group by tenkh

--3.Hiển thị tên khách hàng đã thuê phòng có từ 2 hợp đồng trở lên
select tenkh ,count(*) as thuephong
from khachhang,thuephong
where khachhang.makh = thuephong.makh
group by tenkh
having count(*) >=2

--4 Hiển thị tên khách hàng, điện thoại các khách hàng đã thuê phòng trong ngày 2025-04-01
select tenkh,dthoai,ngbd
from khachhang ,thuephong
where khachhang.makh = thuephong.makh
and ngbd = '2025-04-01'

--5.Hiển thị diện tích và giá của loại phòng ‘khach san’
select dt,giaph,loaiph
from phong
where loaiph ='khach san'

--6.Hiển thị tổng số phòng mỗi loại trong khách sạn
select loaiph,count(*) as tongsophong
from phong
group by loaiph

--6.1 nhung phong co gia thap nhat
select loaiph,giaph
from phong
where giaph <= all(select giaph
					from phong)
--7 Hiển thị giá phòng mỗi loại theo thứ tự giảm dần
select loaiph, giaph
from phong
order by giaph desc

--8 Tạo view hiển thị tên khách hàng, điện thoại khách thuê phòng loại ‘trung cu’
create view bai8
as
	select tenkh,dthoai,loaiph
	from phong
	join ctthuephong on phong.maph = ctthuephong.maph
	join thuephong on ctthuephong.mahd =  thuephong.mahd
	join khachhang on thuephong .makh = khachhang.makh
	where loaiph = 'trung cu'

select * from bai8

--9.Hiển thị tên khách hàng, điện thoại những khách hàng có ngày kết thúc thuêphòng là 2025-04
select tenkh,dthoai,ngkt
from khachhang
join thuephong on khachhang.makh = thuephong.makh
join ctthuephong on thuephong.mahd = ctthuephong.mahd
where year (ngkt) = 2025
and month(ngkt) = 4

 --10.Hiển thị thông tin các phòng trong khách sạn theo giá thuê tăng dần
select *
from phong
order by giaph 

--11.Hiển thị tên, điện thoại những khách hàng thuê phòng có ngày thuê bắt đầu trong 2025-03-12
select tenkh,dthoai,ngbd
from khachhang
join thuephong on khachhang.makh = thuephong.makh
where ngbd = '2025-03-12'

--12.Loại phòng là ‘tro’ trong khách sạn đã có bao nhiêu lượt người thuê.
select loaiph ,count(*) as luotnguoithue
from phong ,ctthuephong
where phong.maph = ctthuephong.maph
and loaiph = 'tro'
group by loaiph


--13.Hiển thị mã hợp đồng của những người thuê phòng có địa chỉ ở ‘thanh hoa'
select thuephong.mahd,tenkh,diachi
from thuephong
join khachhang on thuephong.makh = khachhang.makh
where diachi = 'Thanh hoa'

--14.Hiển thị Giá phòng cao nhất trong khách sạn
--c1
select phong.maph ,loaiph,giaph
from phong
where  giaph >=all (select giaph
					from phong)

--c2
select phong.maph ,loaiph,max(giaph)
from phong
where giaph = (select max(giaph)
				from phong
				group by maph)

backup database quanlikhachsan to disk = 'D:\quanlikhachsan.bak'
