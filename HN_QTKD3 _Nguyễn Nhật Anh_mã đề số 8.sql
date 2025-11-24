create database HotelManagement;
use HotelManagement;

create table Customers (
CustomerId VARCHAR(10) Primary Key,
FullName VARCHAR(100) NOT NULL,
IdentityCard VARCHAR(20) UNIQUE,
PhoneNumber VARCHAR(15)
);

create table Rooms (
RoomId VARCHAR(10) Primary Key,
RoomType ENUM('Standard', 'VIP', 'Suite') default 'Standard',
Price DECIMAL(10, 2),
Capacity INT
);

create table Bookings (
CustomerId VARCHAR(10), 
RoomId VARCHAR(10), 
CheckInDate DATE,
CheckOutDate DATE,
Deposit DECIMAL(10, 2),
Primary key (CustomerId, RoomId),

constraint fk_CustomerId_Customers
foreign key (CustomerId) references Customers(CustomerId),

constraint fk_RoomId_Rooms
foreign key (RoomId) references Rooms(RoomId)

);

INSERT INTO customers (CustomerId, FullName, IdentityCard, PhoneNumber) VALUES 
('KH001', 'Nguyen Van Hung', '123456789', '0901111111'),
('KH002', 'Tran Thi Mai', '987654321', '0902222222'),
('KH003', 'Le Van Long', '111222333', '0903333333'),
('KH004', 'Pham Thi Lan', '444555666', '0904444444'),
('KH005', 'Hoang Van Dat', '777888999', '0905555555');

INSERT INTO rooms (RoomId, RoomType, Price, Capacity) VALUES 
('P101', 'Standard', 500.00, 2),
('P102', 'Standard', 500.00, 2),
('P201', 'VIP', 1000.00, 4); 

INSERT INTO bookings (CustomerId, RoomId, CheckInDate, CheckOutDate, Deposit)VALUES 
('KH001', 'P101', '2023-12-01', '2023-12-05', 200.00),
('KH001', 'P201', '2023-12-10', '2023-12-12', 500.00),
('KH002', 'P102', '2023-12-05', '2023-12-08', 200.00),
('KH003', 'P201', '2023-12-15', '2023-12-20', 500.00),
('KH004', 'P101', '2023-12-20', '2023-12-25', 100.00),
('KH004', 'P102', '2023-12-25', '2023-12-28', 100.00),
('KH005', 'P201', '2023-12-28', '2024-01-02', 600.00);


-- Cập nhật giá phòng (Price) của phòng 'P201' thành 1200.00.
UPDATE rooms
set Price = '1200.00'
where RoomId = 'P201';

-- Cập nhật ngày trả phòng (CheckOutDate) của khách hàng 'KH001' tại phòng 'P101' thành '2023-12-06'.
UPDATE bookings
set CheckOutDate = '2023-12-06'
where CustomerId = 'KH001'
and RoomId = 'P101';

-- Hủy đơn đặt phòng của khách hàng 'KH004' tại phòng 'P102'
delete from bookings
where RoomId = 'P102'
and CustomerId = 'KH004';

-- Lấy danh sách các phòng (RoomId, Price, Capacity) thuộc loại 'Standard'.
select RoomId, Price, Capacity from rooms
where RoomType = 'Standard';

-- Lấy danh sách các khách hàng (FullName, PhoneNumber) có số điện thoại bắt đầu bằng '090'.
select FullName, PhoneNumber from customers
where PhoneNumber like '090%';

-- Lấy danh sách các đơn đặt phòng (CustomerId, RoomId, Deposit) có tiền đặt cọc lớn hơn 400.
select CustomerId, RoomId, Deposit from bookings
where Deposit > 400;

-- Tìm kiếm các khách hàng có tên chứa chữ "Van".
select FullName from customers
where FullName like '%Van%';

-- Lấy danh sách các đơn đặt phòng, sắp xếp theo CheckInDate tăng dần.
select CustomerId, RoomId, CheckInDate from bookings
order by CheckInDate ASC;

-- Lấy ra thông tin của 1 phòng có giá phòng cao nhất.
SELECT MAX(price)
FROM rooms
limit 1; 

-- Thống kê tổng tiền đặt cọc thu được của từng phòng (RoomId).
select RoomId, SUM(Deposit) from bookings 
Group by RoomId; 

-- Đếm số lượng đơn đặt phòng theo từng mã khách hàng (CustomerId). Hiển thị: CustomerId, NumberOfBookings.
select CustomerId, RoomId as NumberOfBookings
from  bookings
order by CustomerId, RoomId 


-- Tìm những phòng (RoomId) đã được đặt ít nhất 3 lần.
select RoomId from rooms
where RoomId = 'P201'
group by RoomId >= 3; 




