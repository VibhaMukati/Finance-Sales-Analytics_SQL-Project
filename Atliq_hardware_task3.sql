/* Generate a chart showing customers 
percentage countribution to the net Sales
*/

with CTE1 as 
   (select c.customer, round(sum(net_sales)/1000000,2) as net_sales_mln
	from gdb0041.net_sales ns
    join dim_customer c
    on c.customer_code = ns.customer_code
	where fiscal_year = 2021
	group by c.customer
    )
    
    select *, 
		(net_sales_mln *100)/sum(net_sales_mln) over () as pct
		from CTE1
		order by net_sales_mln desc;
    
    /*The report Generated from this query can now be
    exported to Visualisation tool/Excel to generate chart
    */