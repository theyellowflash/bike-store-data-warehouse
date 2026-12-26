-- Top 20 percent of products by revenue, with stock left.
declare @totalsales float;

set @totalsales = ( select sum(quantity * list_price * (1 - discount)) from 
bikeforsale_dw.dbo.SalesFact as sf full outer join
bikeforsale_dw.dbo.Product as p on p.product_key = sf.product_key )

select top 20 percent p.product_id, p.product_name, 
convert(decimal(20,2), isnull(sum(quantity * list_price * (1 - discount)),0)) as 'Total Sales',
format(isnull(sum(quantity * list_price * (1 - discount)),0)/@totalsales,'P') as 'Percentage Sales',
max(p.stock_quantity) as 'stocks left' from 
bikeforsale_dw.dbo.SalesFact as sf full outer join
bikeforsale_dw.dbo.Product as p on p.product_key = sf.product_key
group by p.product_id, p.product_name
order by [Total Sales] desc;
