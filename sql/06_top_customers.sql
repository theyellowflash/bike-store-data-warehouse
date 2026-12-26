-- total sales
declare @totalsales float;

set @totalsales = ( select sum(quantity * list_price * (1 - discount)) from 
bikeforsale_dw.dbo.SalesFact as sf inner join
bikeforsale_dw.dbo.Product as p on p.product_key = sf.product_key )


-- top 20 percent customers based on amount spent
-- we should reward these customers !
select top 20 percent c.customer_id, c.[Customer Name],
convert(decimal(20,2), isnull(sum(quantity * list_price * (1 - discount)),0)) as 'Amount Spent',
format(isnull(sum(quantity * list_price * (1 - discount)),0)/@totalsales, 'p') as 'Percentage Spent'
from 
bikeforsale_dw.dbo.salesfact as sf join 
(
select customer_key, customer_id, 
concat(first_name, ' ', last_name) as 'Customer Name'
from BikeForSale_DW.dbo.customer
) as c 
on c.customer_key = sf.customer_key
join bikeforsale_dw.dbo.Product as p 
on p.product_key = sf.product_key

group by c.customer_id, c.[Customer Name]
order by [Amount Spent] desc;
