
DROP TABLE IF EXISTS public.cleaned_supply_chain_data;

CREATE TABLE public.cleaned_supply_chain_data (
    order_id BIGINT,
    order_item_id BIGINT,
    order_date TIMESTAMP,
    shipping_date TIMESTAMP,
    product_category TEXT,
    product_name TEXT,
    order_quantity INTEGER,
    sales NUMERIC(14,2),
    order_profit NUMERIC(14,2),
    market TEXT,
    order_region TEXT,
    customer_segment TEXT,
    order_status TEXT,
    delivery_status TEXT,
    shipping_mode TEXT,
    actual_shipping_days INTEGER,
    scheduled_shipping_days INTEGER,
    delay_days INTEGER,
    late_delivery_flag INTEGER,
    order_month TEXT
);

-- 1. Confirm data import
SELECT COUNT(*) AS total_records FROM public.cleaned_supply_chain_data;
SELECT * FROM public.cleaned_supply_chain_data LIMIT 10;

-- 2. Basic checks
SELECT COUNT(DISTINCT order_id) AS unique_orders
FROM public.cleaned_supply_chain_data;

SELECT MIN(order_date) AS first_order_date, MAX(order_date) AS last_order_date
FROM public.cleaned_supply_chain_data;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_date,
    COUNT(*) FILTER (WHERE product_name IS NULL) AS missing_product_name,
    COUNT(*) FILTER (WHERE order_quantity IS NULL) AS missing_quantity,
    COUNT(*) FILTER (WHERE sales IS NULL) AS missing_sales
FROM public.cleaned_supply_chain_data;

SELECT order_item_id, COUNT(*) AS occurrences
FROM public.cleaned_supply_chain_data
GROUP BY order_item_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

-- 3. Overall operational KPIs
SELECT
    COUNT(*) AS total_order_items,
    COUNT(DISTINCT order_id) AS unique_orders,
    SUM(order_quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit), 2) AS total_order_profit,
    ROUND(AVG(actual_shipping_days), 2) AS avg_actual_shipping_days,
    ROUND(AVG(scheduled_shipping_days), 2) AS avg_scheduled_shipping_days,
    ROUND(AVG(delay_days), 2) AS avg_delay_days,
    ROUND(100.0 * AVG(late_delivery_flag), 2) AS late_delivery_rate_pct
FROM public.cleaned_supply_chain_data;

-- 4. Category analysis
SELECT
    product_category,
    COUNT(*) AS order_items,
    SUM(order_quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit), 2) AS total_profit,
    ROUND(100.0 * SUM(order_profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM public.cleaned_supply_chain_data
GROUP BY product_category
ORDER BY total_sales DESC;

-- Top 10 products
SELECT product_name,
       SUM(order_quantity) AS quantity_sold,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(order_profit), 2) AS total_profit
FROM public.cleaned_supply_chain_data
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 5. Shipping performance
SELECT
    shipping_mode,
    COUNT(*) AS order_items,
    ROUND(AVG(actual_shipping_days), 2) AS avg_actual_days,
    ROUND(AVG(scheduled_shipping_days), 2) AS avg_scheduled_days,
    SUM(late_delivery_flag) AS late_order_items,
    ROUND(100.0 * AVG(late_delivery_flag), 2) AS late_delivery_rate_pct,
    ROUND(AVG(delay_days), 2) AS avg_delay_days
FROM public.cleaned_supply_chain_data
GROUP BY shipping_mode
ORDER BY late_delivery_rate_pct DESC;

SELECT delivery_status, COUNT(*) AS order_items,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM public.cleaned_supply_chain_data
GROUP BY delivery_status
ORDER BY order_items DESC;

SELECT order_id, order_item_id, shipping_mode,
       actual_shipping_days, scheduled_shipping_days, delay_days, delivery_status
FROM public.cleaned_supply_chain_data
WHERE delay_days > 0
ORDER BY delay_days DESC
LIMIT 20;

-- 6. Monthly trend
SELECT
    DATE_TRUNC('month', order_date)::date AS order_month,
    COUNT(*) AS order_items,
    SUM(order_quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit), 2) AS total_profit
FROM public.cleaned_supply_chain_data
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY order_month;

-- 7. Market and regional analysis
SELECT market, COUNT(*) AS order_items,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(order_profit), 2) AS total_profit
FROM public.cleaned_supply_chain_data
GROUP BY market
ORDER BY total_sales DESC;

SELECT order_region, COUNT(*) AS order_items,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(order_profit), 2) AS total_profit,
       ROUND(100.0 * AVG(late_delivery_flag), 2) AS late_delivery_rate_pct
FROM public.cleaned_supply_chain_data
GROUP BY order_region
ORDER BY total_sales DESC;

-- 8. Order status
SELECT order_status, COUNT(*) AS order_items, ROUND(SUM(sales), 2) AS total_sales
FROM public.cleaned_supply_chain_data
GROUP BY order_status
ORDER BY order_items DESC;

-- 9. View to connect to Power BI
CREATE OR REPLACE VIEW public.vw_supply_chain_kpis AS
SELECT * FROM public.cleaned_supply_chain_data;

SELECT * FROM public.vw_supply_chain_kpis LIMIT 10;
