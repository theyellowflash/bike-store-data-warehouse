-- Loads the six dimensions from the source database.

INSERT INTO BikeForSale_DW.dbo.Staff (staff_id, first_name, last_name, email, phone, manager_id)
SELECT staff_id, first_name, last_name, email, phone, manager_id
FROM BikeForSale.sales.staffs;

INSERT INTO BikeForSale_DW.dbo.Store (store_id, store_name, phone, email, street, city, state, zip_code)
SELECT store_id, store_name, phone, email, street, city, state, zip_code
FROM BikeForSale.sales.stores;

INSERT INTO BikeForSale_DW.dbo.customer (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
SELECT customer_id, first_name, last_name, phone, email, street, city, state, zip_code
FROM BikeForSale.sales.customers;

INSERT INTO BikeForSale_DW.dbo.Orders (order_id, order_status_name, required_date, shipped_date)
SELECT
    order_id,
    CASE order_status
        WHEN 1 THEN 'Pending'
        WHEN 2 THEN 'Processing'
        WHEN 3 THEN 'Rejected'
        WHEN 4 THEN 'Completed'
    END,
    required_date,
    shipped_date
FROM BikeForSale.sales.orders;

-- Holidays come from a file, so nobody has to edit SQL every year.
CREATE TABLE #holiday (
    holiday_name VARCHAR(50),
    holiday_date DATE,
    holiday_day  VARCHAR(50)
);

BULK INSERT #holiday
FROM '/data/holidays.csv'
WITH (firstrow = 1, fieldterminator = ',', rowterminator = '\n');

INSERT INTO BikeForSale_DW.dbo.[Time] (date, dayOfMonth, dayOfYear, dayName, quarterOfYear, year, month_name, isHoliday)
SELECT
    order_date,
    DAY(order_date),
    DATEPART(dy, order_date),
    DATENAME(dw, order_date),
    DATEPART(qq, order_date),
    YEAR(order_date),
    DATENAME(m, order_date),
    CASE WHEN EXISTS (SELECT 1 FROM #holiday WHERE holiday_date = order_date) THEN 1 ELSE 0 END
FROM BikeForSale.sales.orders
GROUP BY order_date;

DROP TABLE #holiday;

insert into BikeForSale_DW.dbo.Product
select p.product_id, p.product_name, isnull(b.brand_name, 'N.A.') as brand_name, 
c.category_name, p.model_year, p.list_price, isnull(s.quantity,0) as stock_quantity, 
isnull(o.stock_quantity_date, getdate()) as stock_quantity_date
from bikeforsale.production.products as p 
left join bikeforsale.production.brands as b
on p.brand_id = b.brand_id
left join bikeforsale.production.categories as c 
on c.category_id = p.category_id
left join 
(
    select product_id, sum(quantity) as quantity
    from bikeforsale.production.stocks
    group by product_id
) as s 
on s.product_id = p.product_id
left JOIN
(
    select max(o.order_date) as stock_quantity_date, i.product_id
    from bikeforsale.sales.orders as o join bikeforsale.sales.order_items as i 
    on i.order_id = o.order_id
    group by i.product_id
) as o
on o.product_id = p.product_id;
