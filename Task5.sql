/*
Task 5 - Write a stored procedure to print top n products in
each division by their quantity sold in given financial year
*/
with cte1 as(
select 
p.division, p.product, 
sum(fsm.sold_quantity) sq
from dim_product p join
fact_sales_monthly fsm
on p.product_code = fsm.product_code
where fsm.fiscal_year = 2021
group by p.division,p.product
order by sq desc),
cte2 as(
select *, 
dense_rank() over (partition by division order by sq desc) as drank
from cte1)
select * from cte2 where drank<=3;

