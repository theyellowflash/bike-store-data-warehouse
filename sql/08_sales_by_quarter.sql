-- most sales by quarter ! 
select quarterOfYear, 
convert(decimal(20,2), isnull(sum(quantity * list_price * (1 - discount)),0))
as sales from 
bikeforsale_dw.dbo.salesfact as sf join bikeforsale_dw.dbo.[Time] as t 
on t.time_key = sf.time_key
left join BikeForSale_DW.dbo.Product as p 
on p.product_key = sf.product_key
group by quarterOfYear
order by sales desc;
