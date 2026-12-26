-- total sales by staff
select staff_id, s.[Name of staff], 
convert(decimal(20,2), isnull(sum(quantity * list_price * (1 - discount)),0))
as sales 
from 
bikeforsale_dw.dbo.SalesFact as sf inner join
(
select staff_id, staff_key, 
concat(first_name, ' ', last_name) as 'Name of staff'
from BikeForSale_DW.dbo.staff
) 
as s on s.staff_key = sf.staff_key

left join BikeForSale_DW.dbo.Product as p on p.product_key = sf.product_key

group by s.[Name of staff], staff_id
order by sales desc;
