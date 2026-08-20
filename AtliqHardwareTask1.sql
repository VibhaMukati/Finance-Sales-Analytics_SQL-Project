/*
 Problem Statement --->
 As a product owner I want to generate a report of individual product sales aggregated on a monthly basis 
at the product code level for Chroma India customers for FY2021 so that I can track individual product sales
 and run further product analysis on it in Excel. The report should have the following fields:
1. Month
2. Product name
3. Variant
4. Sold quantity
5. Gross price per item
6. Gross price total
*/

SELECT
    fsm.date,
    fsm.product_code,
    product,
    variant,
    sold_quantity,
    fgp.gross_price AS gross_price_per_unit,
    ROUND(fgp.gross_price * fsm.sold_quantity, 2) AS gross_price_total
FROM
    dim_product p
        JOIN
    fact_sales_monthly fsm ON fsm.product_code = p.product_code
        JOIN
    fact_gross_price fgp ON fsm.product_code = fgp.product_code
        AND fgp.fiscal_year = GET_FISCAL_YEAR(fsm.date)
WHERE
    customer_code = (SELECT DISTINCT
            customer_code
        FROM
            dim_customer
        WHERE
            market = 'India'
                AND Customer LIKE '%croma%') 
        AND GET_FISCAL_YEAR(date) = 2021
ORDER BY date ASC
LIMIT 10000;


