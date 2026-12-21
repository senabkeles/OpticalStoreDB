USE OpticalStoreDB;

-- 1. Categories
INSERT INTO dbo.Categories (CategoryName)
VALUES
    (N'Güneş Gözlüğü'),
    (N'Numaralı Çerçeve'),
    (N'Kontakt Lens'),
    (N'Aksesuar');

-- 2. Products
INSERT INTO dbo.Products (CategoryId, Brand, ModelCole, ProductName, CostPrice, UnitPrice, StockQty, IsActivity)
VALUES
    (1, N'Ray-Ban', N'RB3025', N'Polarize Klasik Güneş Gözlüğü', 1100.00, 1850.00, 25, 1),
    (2, N'Silhouette', N'SL5515', N'Titanyum İnce Çerçeve', 1500.00, 2400.00, 15, 1),
    (3, N'Acuvue', N'Oasys-6', N'Aylık Silikon Hidrojel Lens', 400.00, 650.00, 60, 1),
    (4, N'Zeiss', N'ZK-100', N'Mikrofiber Temizleme Kiti', 90.00, 180.00, 100, 1);

-- 3. Customers
INSERT INTO dbo.Customers (FirstName, LastName, Phone, Email, CreatedAt)
VALUES
    (N'Elif', N'Yılmaz', N'05321112233', N'elif.yilmaz@example.com', '2026-12-01T10:00:00'),
    (N'Mert', N'Kaya', N'05334445566', N'mert.kaya@example.com', '2026-12-02T14:30:00'),
    (N'Zeynep', N'Demir', N'05357778899', N'zeynep.demir@example.com', '2026-12-03T09:15:00');

-- 4. Orders
INSERT INTO dbo.Orders (CustomerId, OrderDate, PaymentMethod, OrderStatus)
VALUES
    (1, '2026-12-10T11:20:00', N'Kredi Kartı', N'Tamamlandı'),
    (2, '2026-12-12T16:45:00', N'Nakit', N'Hazırlanıyor'),
    (3, '2026-12-15T13:10:00', N'Havale', N'Onaylandı');

-- 5. OrderItems
INSERT INTO dbo.OrderItems (OrderId, ProductId, Quantity, UnitPrice, DiscountAmount)
VALUES
    (1, 1, 1, 1850.00, 0.00),
    (1, 4, 1, 180.00, 0.00),
    (2, 2, 1, 2400.00, 150.00),
    (3, 3, 2, 650.00, 50.00);
