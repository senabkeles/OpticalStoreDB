USE OpticalStoreDB;

-- 1. Kategoriler
INSERT INTO dbo.Categories (CategoryName)
VALUES
    (N'Güneş Gözlüğü'),
    (N'Numaralı Çerçeve'),
    (N'Kontakt Lens'),
    (N'Aksesuar');

-- 2. Ürünler (CategoryId 1-4 aralığına bağlı)
INSERT INTO dbo.Products (CategoryId, ProductName, UnitPrice, StockQuantity)
VALUES
    (1, N'Polarize Klasik Güneş Gözlüğü', 1850.00, 25),
    (2, N'Titanyum İnce Çerçeve', 2400.00, 15),
    (3, N'Aylık Silikon Hidrojel Lens', 650.00, 60),
    (4, N'Mikrofiber Temizleme Kiti', 180.00, 100);

-- 3. Müşteriler
INSERT INTO dbo.Customers (FullName, Email, Phone)
VALUES
    (N'Elif Yılmaz', N'elif.yilmaz@example.com', N'05321112233'),
    (N'Mert Kaya', N'mert.kaya@example.com', N'05334445566'),
    (N'Zeynep Demir', N'zeynep.demir@example.com', N'05357778899');

-- 4. Siparişler (CustomerId 1-3 aralığına bağlı)
INSERT INTO dbo.Orders (CustomerId, OrderDate, TotalAmount)
VALUES
    (1, '2026-12-10', 2030.00),
    (2, '2026-12-12', 2400.00),
    (3, '2026-12-15', 1300.00);

-- 5. Sipariş Kalemleri (OrderId ve ProductId mevcut kayıtlara bağlı)
INSERT INTO dbo.OrderItems (OrderId, ProductId, Quantity, UnitPrice)
VALUES
    (1, 1, 1, 1850.00),
    (1, 4, 1, 180.00),
    (2, 2, 1, 2400.00),
    (3, 3, 2, 650.00);