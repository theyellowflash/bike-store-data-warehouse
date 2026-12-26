-- Swaps source ids for warehouse keys. One row per order line.
insert into bikeforsale_dw.dbo.SalesFact
(time_key, order_key, customer_key, staff_key, store_key, product_key, quantity, discount)
select 
time_key, order_key, customer_key, staff_key, store_key, product_key, quantity, discount
from 
bikeforsale.sales.orders o inner join bikeforsale.sales.order_items oi 
on oi.order_id = o.order_id

inner join BikeForSale_DW.dbo.Orders od
on o.order_id = od.order_id

inner join BikeForSale_DW.dbo.customer c
on o.customer_id = c.customer_id

inner join BikeForSale_DW.dbo.staff sf
on o.staff_id = sf.staff_id

inner join BikeForSale_DW.dbo.store st
on o.store_id = st.store_id

inner join BikeForSale_DW.dbo.Product p
on oi.product_id = p.product_id

inner join BikeForSale_DW.dbo.[Time] t
on o.order_date = t.date;
