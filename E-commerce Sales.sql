create database Primeor_Ecommerce
use Primeor_Ecommerce

-- • Top 10 profitable products 
SELECT TOP 10
    product_name,
    SUM(profit) AS total_profit
FROM Dataset_Ecommerce
GROUP BY product_name
ORDER BY total_profit DESC
-- • Top 10 customers by sales 
SELECT TOP 10 
    customer_name, 
    ROUND(SUM(sales), 2) AS total_sales,
    COUNT(DISTINCT order_id) AS total_orders
FROM Dataset_Ecommerce
GROUP BY customer_name
ORDER BY total_sales DESC;
-- • Region-wise total sales
SELECT 
    region, 
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM Dataset_Ecommerce
GROUP BY region
ORDER BY total_sales DESC;
-- • Category-wise average profit
SELECT 
    category, 
    ROUND(AVG(profit), 2) AS avg_profit,
    ROUND(SUM(profit), 2) AS total_profit
FROM Dataset_Ecommerce
GROUP BY category
ORDER BY avg_profit DESC;
-- • Highest discount category 
SELECT 
    category, 
    ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM Dataset_Ecommerce
GROUP BY category
ORDER BY avg_discount_pct DESC;
-- • Orders with negative profit 
SELECT 
    order_id, 
    order_date, 
    customer_name, 
    category, 
    sub_category, 
    product_name, 
    ROUND(sales, 2) AS sales, 
    ROUND(discount, 2) AS discount, 
    ROUND(profit, 2) AS profit
FROM Dataset_Ecommerce
WHERE profit < 0
ORDER BY profit ASC;
-- • Monthly sales trend 
SELECT 
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month_num,
    DATENAME(MONTH, order_date) AS order_month,
    ROUND(SUM(sales), 2) AS monthly_sales,
    ROUND(SUM(profit), 2) AS monthly_profit
FROM Dataset_Ecommerce
GROUP BY YEAR(order_date), MONTH(order_date), DATENAME(MONTH, order_date)
ORDER BY order_year, order_month_num;

-- • Market-wise revenue analysis 
SELECT 
    market, 
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / NULLIF(SUM(sales), 0)) * 100, 2) AS profit_margin_pct
FROM Dataset_Ecommerce
GROUP BY market
ORDER BY total_revenue DESC;

-- • Top-performing sub-categories 
SELECT 
    sub_category, 
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM Dataset_Ecommerce
GROUP BY sub_category, category
ORDER BY total_sales DESC;

-- • Ship mode usage analysis
SELECT 
    ship_mode, 
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_items,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 2) AS profit_margin
FROM Dataset_Ecommerce
GROUP BY ship_mode
ORDER BY total_orders DESC;