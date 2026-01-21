-- PHẦN 1: THIẾT KẾ CSDL & CHÈN DỮ LIỆU (25 ĐIỂM)
create database prj;
use prj;
-- 1. Thiết kế bảng (15 điểm): Viết câu lệnh DDL tạo CSDL gồm 5 bảng với đầy đủ ràng buộc theo mô tả sau:

--   - Bảng 1 (Shippers): Lưu thông tin đơn vị vận chuyển/tài xế gồm: Mã tài xế, Họ tên(không để trống), Số điện thoại (duy nhất), Loại bằng lái(không để trống), Điểm đánh giá (0-5 sao, mặc định 5.0).

create table Shippers(
	Shippers_id int auto_increment primary key,
    name varchar(255) not null,
    phone char(10) unique,
    type varchar(255) not null,
    score float default 5.0 check (score>=0)
);

 -- - Bảng 2 (Vehicle_Details): Lưu chi tiết phương tiện của tài xế gồm: Mã phương tiện, Mã tài xế, Biển số xe (duy nhất), Loại xe (Tải, Xe máy, Container), Trọng tải tối đa (phải lớn hơn 0).
 
 create table Vehicle_Details(
	Vehicle_Details_id int primary key,
    Shippers_id int not null,
    bienSoXe varchar(255) unique,
    type  enum('Tải', 'Xe máy', 'Container'),
    trongTaiToiDa int check (trongTaiToiDa>0),
    
    foreign key(Shippers_id) references Shippers(Shippers_id)
 );
 
 --   - Bảng 3 (Shipments): Lưu thông tin các lô hàng gồm: Mã vận đơn, Tên hàng hóa, Trọng lượng thực tế (phải lớn hơn 0), Giá trị hàng hóa, Trạng thái (Ví dụ: 'In Transit', 'Delivered', 'Returned').
 create table Shipments(
	Shipments_id int  primary key,
    name varchar(255) ,
    trongLuongThucTe float check (trongLuongThucTe >0),
    price float ,
    status enum ( 'In Transit', 'Delivered', 'Returned')
 );
 
 --   - Bảng 4 (Delivery_Orders): Lưu thông tin phiếu điều phối gồm: Mã phiếu, Mã vận đơn, Mã tài xế đảm nhận, Thời gian điều phối (mặc định hiện tại), Phí vận chuyển, Trạng thái phiếu (Ví dụ: 'Pending', 'Processing', 'Finished').
 
 create table Delivery_Orders(
	Delivery_Orders_id int primary key ,
    Shipments_id int not null,
    Shippers_id int not null,
    time datetime default current_timestamp,
    price float,
    status enum ( 'Pending', 'Processing', 'Finished'),
    foreign key(Shipments_id) references Shipments(Shipments_id),
    foreign key(Shippers_id) references Shippers(Shippers_id)
 );
 
 --   - Bảng 5 (Delivery_Log): Lưu lịch sử di chuyển gồm: Mã nhật ký, Mã phiếu điều phối, Vị trí hiện tại, Thời điểm ghi nhận, Ghi chú (Ví dụ: 'Rời kho', 'Đang giao', 'Đã đến điểm đích').
 create table Delivery_Log(
	Delivery_Log_id int auto_increment primary key,
    Delivery_Orders_id int not null ,
    viTriHienTai varchar(255),
    time datetime default current_timestamp,
    log varchar(255),
    
    foreign key(Delivery_Orders_id) references Delivery_Orders(Delivery_Orders_id)
 );
 
 
 
 -- 2. DML (10 điểm): 
-- Viết câu lệnh insert dữ liệu mẫu như dưới đây, tối thiểu 5 bản ghi mẫu cho mỗi bảng.

  
  insert into Shippers(name,phone ,type,score)
  value 
  ('Nguyen Van An',
'0901234567',
'C',
4.8),
('Tran Thi Binh',
'0912345678',
'A2',
5.0),
('Le Hoang Nam',
'0983456789',
'FC',
4.2),
('Pham Minh Duc',
'0354567890',
'B2',
4.9),
('Hoang Quoc Viet',
'0775678901',
'C',
4.7);


insert into Vehicle_Details 
value
(101,
1,
'29C-123.45',
'Tải',
3500),
(102,
2,
'59A-888.88',
'Xe máy',
500),
(103,
3,
'15R-999.99',
'Container',
32000),
(104,
4,
'30F-111.22',
'Tải',
1500),
(105,
5,
'43C-444.55',
'Tải',
5000);


insert into  Shipments
values 
(5001,
'Smart TV Samsung 55 inch',
25.5,
15000000,
'In Transit'),
(5002,
'Laptop Dell XPS',
2.0,
35000000,
'Delivered'),
(5003,
'Máy nén khí công nghiệp',
450.0,
120000000,
'In Transit'),
(5004,
'Thùng trái cây nhập khẩu',
15.0,
2500000,
'Returned'),
(5005,
'Máy giặt LG Inverter',
70.0,
9500000,
'In Transit');

insert into Delivery_Orders(Delivery_Orders_id,Shipments_id,Shippers_id,price,status)
value 
(9001,
5001,
1,2000000,
'Processing'),
(9002,
5002,
2,3500000,
'Finished'),
(9003,
5003,
3,2500000,
'Processing'),
(9004,
'5004',
5,1500000,
'Finished'),
(9005,
5005,
4,2500000,
'Pending');

insert into Delivery_Log(Delivery_Orders_id,viTriHienTai,log)
value
(9001,
'Kho tổng (Hà Nội)',
'Rời kho'),
(9001,
'Trạm thu phí Phủ Lý',
'Đang giao'
),
(9002,
'Quận 1, TP.HCM','Đã đến điểm đích'),
(9003,
'Cảng Hải Phòng',
'Rời kho'

),
(9004,
'Kho hoàn hàng (Đà Nẵng)','Đã nhập kho trả hàng');



--   1. Viết câu lệnh tăng phí vận chuyển thêm 10% cho tất cả các phiếu điều phối có trạng thái 'Finished' và có trọng lượng hàng hóa lớn hơn 100kg.
update Shipments set price =price * 1.1 where status ='Finished'and trongLuongThucTe>100;


--   2. Viết câu lệnh xóa các bản ghi trong nhật ký di chuyển (Delivery_Log) có thời điểm ghi nhận trước ngày 17/05/2024. 

delete from Delivery_Log where time <'2024-05-17';

-- PHẦN 2: TRUY VẤN DỮ LIỆU CƠ BẢN (15 ĐIỂM)

--   - Câu 1 (5đ): Liệt kê danh sách các phương tiện Biển số xe, Loại xe, Trọng tải tối đa có trọng tải trên 5.000kg hoặc thuộc loại xe 'Container' nhưng có trọng tải dưới 2.000kg.
select bienSoXe,type,trongTaiToiDa 
from Vehicle_Details 
where trongTaiToiDa>5000 or type ='Container' and trongTaiToiDa<2000;


--   - Câu 2 (5đ): Lấy Họ tên, Số điện thoại của tài xế có Điểm đánh giá từ 4.5 đến 5.0 và Số điện thoại bắt đầu bằng '090'.
select name ,phone
from Shippers
where score between 4.5 and 5 ;

--   - Câu 3 (5đ): Viết truy vấn để hiển thị danh sách các vận đơn ở trang thứ 2(giả sử mỗi trang có 2 đơn), với điều kiện danh sách gốc được sắp xếp giảm dần theo Giá trị hàng hóa..

select * from Shipments
order by price desc;


-- PHẦN 4: INDEX VÀ VIEW (10 ĐIỂM)
 -- - Câu 1 (5đ): Tạo một Composite Index tên idx_shipment_status_value trên bảng Shipments gồm hai cột: Trạng thái và Giá trị hàng hóa.
create view idx_shipment_status_value as
select status,price 
from Shipments;

--   - Câu 2 (5đ): Tạo một View tên vw_driver_performance hiển thị: Họ tên tài xế, Tổng số chuyến hàng đã nhận và Tổng doanh thu phí vận chuyển (không tính các đơn bị 'Cancelled').

create view vw_driver_performance as

