IF DB_ID('2500018888') IS NULL
BEGIN
    CREATE DATABASE [2500018888];
END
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

(N'Trà Đào Cam Sả ZuiZui', 40000, N'Vị nồng ấm từ sả tươi, cam vàng mọng nước kết hợp đào giòn.', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?q=80&w=600', 2),
(N'Trà Xoài Chanh Dây', 42000, N'Mứt xoài chín mọng ngọt ngào hòa quyện chanh dây chua thanh.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 2),
(N'Trà Vải Lài Mộng Mơ', 39000, N'Lục trà nhài thanh mát kết hợp quả vải tươi mọng nước.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 2),
(N'Trà Dâu Tây Tuyết Nhiệt Đới', 42000, N'Dâu tây Đà Lạt dầm chua ngọt tươi mát giải nhiệt cực tốt.', 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?q=80&w=600', 2),

(N'Sữa Tươi Trân Châu Đường Đen', 42000, N'Sữa tươi Dalatmilk béo thơm kết hợp trân châu đường đen dẻo quánh.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 3),
(N'Sữa Tươi Sương Sáo Đường Đen', 38000, N'Sữa tươi kết hợp thạch sương sáo dai giòn mát lạnh.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 3),
(N'Sữa Tươi Khoai Môn Dầm', 45000, N'Khoai môn tươi sên mịn bùi béo kết hợp sữa tươi thanh trùng.', 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?q=80&w=600', 3),
(N'Sữa Tươi Matcha Uji', 45000, N'Matcha trà xanh Uji Nhật Bản phối hợp phân lớp cùng sữa tươi.', 'https://images.unsplash.com/photo-1541658016709-82535e94bc69?q=80&w=600', 3),

(N'Chocolate Cookie Đá Xay', 48000, N'Bánh Oreo xay nhuyễn cùng sô-cô-la và lớp kem whipping.', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?q=80&w=600', 4),
(N'Matcha Đá Xay Kem Tươi', 48000, N'Trà xanh Nhật Bản xay đá tuyết phủ bông kem tươi béo ngậy.', 'https://images.unsplash.com/photo-1541658016709-82535e94bc69?q=80&w=600', 4),
(N'Cà Phê Đá Xay Caramel', 45000, N'Cà phê Robusta xay đá tuyết cùng sốt caramel thơm lừng.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 4),
(N'Xoài Đá Xay Kem Cheese', 48000, N'Xoài chín tươi xay đá mịn phủ lớp váng phô mai béo mặn.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?q=80&w=600', 4),

(N'Lục Trà Macchiato', 38000, N'Lớp kem phô mai béo mặn phủ trên nền lục trà nhài thanh khiết.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5),
(N'Trà Đen Macchiato', 38000, N'Trà đen đậm vị kết hợp váng kem sữa phô mai mịn màng.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5),
(N'Cà Phê Muối ZuiZui', 35000, N'Cà phê Robusta Đắk Lắk đậm đà hòa quyện kem muối mặn béo.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5),
(N'Cà Phê Sữa Đá Sài Gòn', 29000, N'Cà phê pha phin truyền thống kết hợp sữa đặc ngọt ngào.', 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?q=80&w=600', 5);