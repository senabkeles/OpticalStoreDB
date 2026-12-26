# OpticalStoreDB

SQL Server portfolio database for an optical store.

## Structure
- `schema_snapshot.sql`: Schema notes and custom column overview
- `seed.sql`: Sample `INSERT` data across all 5 tables
- `03_queries.sql`: Category revenue, product profit/stock, and customer spending queries

## Tables & Relationships
- Tables: `Categories`, `Products`, `Customers`, `Orders`, `OrderItems`
- Foreign keys: 4 verified relationships
- Key fields: `Products` (`Brand`, `ModelCole`, `CostPrice`, `StockQty`, `IsActivity`), `Customers` (`FirstName`, `LastName`, `CreatedAt`), `Orders` (`PaymentMethod`, `OrderStatus`), `OrderItems` (`DiscountAmount`)

## Status
- Schema verified in SSMS
- Seed data inserted and validated without errors
- Reporting queries tested and ready for next enhancements (views or stored procedures)
