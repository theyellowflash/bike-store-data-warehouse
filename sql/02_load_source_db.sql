-- Loads the source files. Parent tables go first so foreign keys resolve.
USE BikeForSale;
GO

bulk insert sales.stores
from '/data/store.csv'
with (
    format = 'csv',
    firstrow = 2
)
GO

bulk insert sales.staffs
from '/data/staff.csv'
with (
    format = 'csv',
    firstrow = 2
)
GO

bulk insert sales.customers
from '/data/customers.csv'
with (
    format = 'csv',
    firstrow = 2
)
GO

bulk insert production.categories
from '/data/category.csv'
with (
    format = 'csv',
    firstrow = 2
)
GO

bulk insert production.brands
from '/data/brands.csv'
with (
    format = 'csv',
    firstrow = 2
)
GO

DECLARE @products VARCHAR(MAX)

SELECT @products = BulkColumn
FROM OPENROWSET 
(BULK '/data/products.json', SINGLE_CLOB) 
AS j

insert into production.products

select * from openjson(@products, '$')
with (
    product_id varchar(10), 
    product_name VARCHAR (255) , 
    brand_id varchar(5), 
    category_id varchar(5), 
    model_year int,
    list_price decimal(10,2)
) as j
GO

-- sales.orders is supplied as INSERT statements (Orders.sql). Run that file here.

bulk insert sales.order_items
from '/data/order items.csv'
with (
    format = 'csv',
    firstrow = 2
)
GO

bulk insert production.stocks
from '/data/stocks.csv'
with (
    format = 'csv',
    firstrow = 2
)
GO
