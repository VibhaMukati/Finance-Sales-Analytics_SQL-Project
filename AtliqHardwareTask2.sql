/* Monthly gross sales of Croma - report should have two columns month and gross Sales
*/

select fsm.date, sum(fsm.sold_quantity * fgp.gross_price) as gross_sales

from fact_sales_monthly fsm
join fact_gross_price fgp
on fsm.product_code = fgp.product_code
and get_fiscal_year(fsm.date) = fgp.fiscal_year
where fsm.customer_code = 90002002 and 
fsm.fiscal_year = 2021
group by fsm.date
order by fsm.date asc
;
