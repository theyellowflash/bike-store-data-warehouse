-- query stocks left total  
-- and put the percentage needed to restock for each store 

declare @today date, @stockinterval int, @stocklimit int

-- The data is historical, so "today" is a fixed date.
set @today = '27 Nov 2016'

-- assuming stock is supplied every 3 months
set @stockinterval = 3

set @stocklimit = 32

select product_id, product_name, 
format(convert(float, isnull([Santa Cruz Bikes],0)) / (isnull([Santa Cruz Bikes], 0) + isnull([Baldwin Bikes], 0) + isnull([Rowlett Bikes], 0)) ,'P') as [Santa Cruz Bikes], 
format(convert(float, isnull([baldwin Bikes],0)) / (isnull([Santa Cruz Bikes], 0) + isnull([Baldwin Bikes], 0) + isnull([Rowlett Bikes], 0)) ,'P') as [Baldwin Bikes], 
format(convert(float, isnull([rowlett Bikes],0)) / (isnull([Santa Cruz Bikes], 0) + isnull([Baldwin Bikes], 0) + isnull([Rowlett Bikes], 0)) ,'P') as [Rowlett Bikes],
stocks
from (
select p.product_id, p.product_name, st.store_name, sum(quantity) as quantitybought, max(stock_quantity) as stocks

from BikeForSale_DW.dbo.SalesFact as sf

-- left join, we dont need products that have not been sold before
left join bikeforsale_dw.dbo.Product as p 
on p.product_key = sf.product_key

full outer join bikeforsale_dw.dbo.[Time] as t 
on t.time_key = sf.time_key

full outer join bikeforsale_dw.dbo.store as st 
on st.store_key = sf.store_key

where [date] > dateadd(month, -@stockinterval, @today) 
and [date] < @today

group by product_name, store_name, sf.product_key, product_id

) as o pivot (
    sum(quantitybought)
    for store_name in ([Santa Cruz Bikes], [Baldwin Bikes], [Rowlett Bikes])
) as pivottable

where stocks < @stocklimit
order by stocks asc;
