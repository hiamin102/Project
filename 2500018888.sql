USE [master];
GO
IF DB_ID('2500018888') IS NOT NULL
BEGIN
    ALTER DATABASE [2500018888] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [2500018888];
END
GO
CREATE DATABASE [2500018888];
GO
USE [2500018888];
GO
CREATE TABLE CategoriesDb (
    CategoryId INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100),
    Description NVARCHAR(255)
);

CREATE TABLE ProductsDb (
    ProductId INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(200),
    Price INT, 
    Description NVARCHAR(MAX),
    Image NVARCHAR(500),
    CategoryId INT REFERENCES CategoriesDb(CategoryId) 
);

CREATE TABLE UsersDb (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(50),
    Password VARCHAR(100),
    FullName NVARCHAR(100),
    Phone VARCHAR(15),
    Address NVARCHAR(255),
    Role VARCHAR(20)
);

CREATE TABLE OrdersDb (
    OrderId INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT REFERENCES UsersDb(UserId),
    CustomerName NVARCHAR(100),
    CustomerPhone VARCHAR(15),
    ShippingAddress NVARCHAR(255),
    OrderDate DATETIME,
    TotalAmount INT,
    PaymentMethod NVARCHAR(50),
    OrderStatus NVARCHAR(50)
);

CREATE TABLE OrderDetailsDb (
    OrderDetailId INT IDENTITY(1,1) PRIMARY KEY,
    OrderId INT REFERENCES OrdersDb(OrderId),
    ProductId INT REFERENCES ProductsDb(ProductId),
    Quantity INT,
    UnitPrice INT,
    Size VARCHAR(10)
);
INSERT INTO CategoriesDb (CategoryName, Description) VALUES
(N'Trà Sữa ZuiZui', N'Các loại trà sữa đậm vị trà, béo vị sữa'),
(N'Trà Trái Cây', N'Trà thanh mát kết hợp trái cây tươi sảng khoái'),
(N'Sữa Tươi', N'Sữa tươi thanh trùng Dalatmilk béo thơm'),
(N'Đá Xay ZuiZui', N'Thức uống xay đá tuyết mát lạnh kèm kem tươi'),
(N'Cà Phê & Macchiato', N'Cà phê đậm đà và các dòng trà phủ váng kem phô mai');
INSERT INTO UsersDb(Username, Password, FullName, Role) VALUES
('admin', '123456', N'Quản Trị ZuiZui', 'Admin'),
('khachhang', '123456', N'Nguyễn Văn A', 'Customer');
INSERT INTO ProductsDb (ProductName, Price, Description, Image, CategoryId) VALUES

(N'Trà Sữa Oolong Nướng ZuiZui', 35000, N'Trà Oolong sao nướng nhiệt độ cao đậm đà kết hợp sữa béo dịu.', 'https://images.unsplash.com/photo-1558857563-b371033873b8?q=80&w=600', 1),
(N'Trà Sữa Khủng Long ZuiZui', 39000, N'Trà sữa truyền thống đậm đà, rưới sốt đường đen quanh thành ly.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 1),
(N'Trà Sữa Khoai Môn', 38000, N'Vị béo ngậy ngọt bùi tự nhiên từ khoai môn tươi sên mịn.', 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?q=80&w=600', 1),
(N'Trà Sữa Thái Xanh', 32000, N'Trà Thái Xanh truyền thống thanh mát, thoảng hương hoa nhài.', 'https://images.unsplash.com/photo-1517256064527-09c73fc73e38?q=80&w=600', 1),
(N'Trà Sữa Thái Đỏ', 32000, N'Trà Thái Đỏ thơm nồng vị thảo mộc hòa quyện cùng sữa béo.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 1),
(N'Trà Sữa Trân Châu Hoàng Gia', 36000, N'Trà đen Assam đậm vị trà cổ điển kèm trân châu đen dẻo giòn.', 'https://images.unsplash.com/photo-1558857563-b371033873b8?q=80&w=600', 1),
(N'Trà Sữa Matcha Nhật Bản', 42000, N'Bột trà xanh Matcha Uji nhập khẩu béo đắng hài hòa.', 'https://images.unsplash.com/photo-1541658016709-82535e94bc69?q=80&w=600', 1),
(N'Trà Sữa Chocolate', 38000, N'Cốt trà sữa hòa quyện ca cao nguyên chất đậm đà.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 1),
(N'Trà Sữa Jasmine Blossom', 35000, N'Lục trà nhài hương thơm thanh khiết nhẹ nhàng.', 'https://images.unsplash.com/photo-1517256064527-09c73fc73e38?q=80&w=600', 1),
(N'Trà Sữa Đậu Đỏ Hạt Dẻ', 40000, N'Trà sữa thơm béo kết hợp topping đậu đỏ sên ngọt bùi.', 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?q=80&w=600', 1),
(N'Trà Sữa Caramel Muối', 39000, N'Sốt Caramel cháy ngọt ngào nhấn nhá chút muối biển mặn nhẹ.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 1),
(N'Trà Sữa Hạt Dẻ Nướng', 40000, N'Hương vị hạt dẻ nướng thơm lừng kết hợp cốt trà đậm đà.', 'https://images.unsplash.com/photo-1558857563-b371033873b8?q=80&w=600', 1),

(N'Trà Đào Cam Sả ZuiZui', 40000, N'Vị nồng ấm từ sả tươi, cam vàng mọng nước kết hợp đào giòn.', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?q=80&w=600', 2),
(N'Trà Xoài Chanh Dây', 42000, N'Mứt xoài chín mọng ngọt ngào hòa quyện chanh dây chua thanh.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 2),
(N'Trà Vải Lài Mộng Mơ', 39000, N'Lục trà nhài thanh mát kết hợp quả vải tươi mọng nước.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 2),
(N'Trà Dâu Tây Tuyết Nhiệt Đới', 42000, N'Dâu tây Đà Lạt dầm chua ngọt tươi mát giải nhiệt cực tốt.', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?q=80&w=600', 2),
(N'Trà Ổi Hồng Hạt Chia', 38000, N'Hương ổi hồng thơm ngát kết hợp hạt chia bổ dưỡng.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 2),
(N'Trà Tắc Xí Muội Mát Lạnh', 32000, N'Vị tắc chua dịu kết hợp xí muội mặn mặn ngọt ngọt.', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?q=80&w=600', 2),
(N'Trà Dưa Hấu Bạc Hà', 38000, N'Dưa hấu ép tươi nguyên chất phối hợp lá bạc hà mát lạnh.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 2),
(N'Trà Chanh Hồng Kông', 30000, N'Vị chanh vàng Hồng Kông đậm đà thanh nhiệt mùa hè.', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?q=80&w=600', 2),
(N'Trà Nho Mẫu Đơn Thạch Băng', 45000, N'Nho mẫu đơn tươi ngọt lịm kết hợp thạch băng trong suốt.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 2),
(N'Trà Mãng Cầu Tươi', 42000, N'Tép mãng cầu xiêm chua ngọt dầm cùng nền trà sen thanh nhẹ.', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?q=80&w=600', 2),
(N'Trà Bưởi Hồng Mật Ong', 40000, N'Tép bưởi hồng mọng nước kết hợp mật ong rừng nguyên chất.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 2),
(N'Trà Kiwi Chanh Vàng', 39000, N'Kiwi xanh tươi mát chua ngọt hòa quyện cùng cốt trà Oolong.', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?q=80&w=600', 2),

(N'Sữa Tươi Trân Châu Đường Đen', 42000, N'Sữa tươi Dalatmilk béo thơm kết hợp trân châu đường đen dẻo quánh.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 3),
(N'Sữa Tươi Sương Sáo Đường Đen', 38000, N'Sữa tươi kết hợp thạch sương sáo dai giòn mát lạnh.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 3),
(N'Sữa Tươi Khoai Môn Dầm', 45000, N'Khoai môn tươi sên mịn bùi béo kết hợp sữa tươi thanh trùng.', 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?q=80&w=600', 3),
(N'Sữa Tươi Matcha Uji', 45000, N'Matcha trà xanh Uji Nhật Bản phối hợp phân lớp cùng sữa tươi.', 'https://images.unsplash.com/photo-1541658016709-82535e94bc69?q=80&w=600', 3),
(N'Sữa Tươi Chocolate Banoffee', 42000, N'Sữa tươi béo ngậy phủ sốt sô-cô-la nguyên chất.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 3),
(N'Sữa Tươi Dâu Tây Dầm', 45000, N'Mứt dâu tây tươi tự làm hòa quyện dòng sữa tươi trắng mịn.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 3),

(N'Chocolate Cookie Đá Xay', 48000, N'Bánh Oreo xay nhuyễn cùng sô-cô-la và lớp kem whipping.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 4),
(N'Matcha Đá Xay Kem Tươi', 48000, N'Trà xanh Nhật Bản xay đá tuyết phủ bông kem tươi béo ngậy.', 'https://images.unsplash.com/photo-1541658016709-82535e94bc69?q=80&w=600', 4),
(N'Cà Phê Đá Xay Caramel', 45000, N'Cà phê Robusta xay đá tuyết cùng sốt caramel thơm lừng.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 4),
(N'Xoài Đá Xay Kem Cheese', 48000, N'Xoài chín tươi xay đá mịn phủ lớp váng phô mai béo mặn.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 4),
(N'Blueberry Đá Xay Tuyết', 48000, N'Việt quất mọng nước xay đá tuyết chua ngọt mát lạnh.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 4),

(N'Lục Trà Macchiato', 38000, N'Lớp kem phô mai béo mặn phủ trên nền lục trà nhài thanh khiết.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5),
(N'Trà Đen Macchiato', 38000, N'Trà đen đậm vị kết hợp váng kem sữa phô mai mịn màng.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5),
(N'Cà Phê Muối ZuiZui', 35000, N'Cà phê Robusta Đắk Lắk đậm đà hòa quyện kem muối mặn béo.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5),
(N'Cà Phê Sữa Đá Sài Gòn', 29000, N'Cà phê pha phin truyền thống kết hợp sữa đặc ngọt ngào.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5),
(N'Bạc Xỉu Sữa Mới', 32000, N'Nhiều sữa tươi béo thơm điểm xuyết chút hương vị cà phê nhẹ.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5);