-- ==================================================
-- PROJECT: SUPERMARKET SALES ANALYTICS
-- AUTHOR: MOHAMMED SAYEED S
-- DATABASE: PostgreSQL (Neon)
-- DATABASE NAME: neondb
-- SCHEMA: public
-- TABLE: sales_transactions
-- DATASET: Sales1.csv
-- PERIOD: January - March 2019
-- TOTAL RECORDS: 1000
-- ==================================================

-- SECTION 01: DATABASE SETUP

-- Verify database name, schema and PostgreSQL version
SELECT
    current_database() AS database_name,
    current_schema() AS current_schema,
    version() AS postgresql_version;

-- Inspect the sales table structure
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
    AND table_name = 'sales_transactions'
ORDER BY ordinal_position;

-- Verify total records
SELECT COUNT(*) AS total_records
FROM public.sales_transactions;

-- Preview sales records
SELECT *
FROM public.sales_transactions
ORDER BY date
LIMIT 10;

-- SECTION 02: DATA QUALITY VALIDATION

-- Check for missing values in key columns
SELECT
    COUNT(*) - COUNT(invoice_id) AS missing_invoice,
    COUNT(*) - COUNT(city) AS missing_city,
    COUNT(*) - COUNT(product_line) AS missing_product,
    COUNT(*) - COUNT(total) AS missing_revenue,
    COUNT(*) - COUNT(date) AS missing_date
FROM public.sales_transactions;

-- Check for duplicate invoice IDs
SELECT
    invoice_id,
    COUNT(*) AS duplicate_count
FROM public.sales_transactions
GROUP BY invoice_id
HAVING COUNT(*) > 1;

-- Check for invalid numerical values
SELECT *
FROM public.sales_transactions
WHERE quantity <= 0
   OR unit_price <= 0
   OR total <= 0
   OR rating < 0
   OR rating > 10;

-- Verify dataset date range
SELECT
    MIN(date) AS start_date,
    MAX(date) AS end_date
FROM public.sales_transactions;

-- SECTION 03: KEY PERFORMANCE INDICATORS

-- Calculate overall business performance KPIs
SELECT
    ROUND(SUM(total)::numeric, 2) AS total_revenue,
    COUNT(DISTINCT invoice_id) AS total_transactions,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(gross_income)::numeric, 2) AS total_gross_income,
    ROUND(AVG(rating)::numeric, 2) AS average_customer_rating,
    ROUND(
        SUM(total)::numeric /
        NULLIF(COUNT(DISTINCT invoice_id), 0), 2
    ) AS average_transaction_value,
    ROUND(
        SUM(gross_income)::numeric * 100 /
        NULLIF(SUM(total)::numeric, 0), 2
    ) AS gross_margin_percentage
FROM public.sales_transactions;

-- SECTION 04: SALES AND REVENUE ANALYSIS

-- Monthly revenue analysis
SELECT
    DATE_TRUNC('month', date) AS sales_month,
    ROUND(SUM(total)::numeric, 2) AS monthly_revenue
FROM public.sales_transactions
GROUP BY DATE_TRUNC('month', date)
ORDER BY sales_month;


-- City-wise revenue analysis
SELECT
    city,
    ROUND(SUM(total)::numeric, 2) AS total_revenue
FROM public.sales_transactions
GROUP BY city
ORDER BY total_revenue DESC;


-- Branch-wise revenue analysis
SELECT
    branch,
    ROUND(SUM(total)::numeric, 2) AS total_revenue
FROM public.sales_transactions
GROUP BY branch
ORDER BY total_revenue DESC;


-- Product category revenue analysis
SELECT
    product_line,
    ROUND(SUM(total)::numeric, 2) AS total_revenue
FROM public.sales_transactions
GROUP BY product_line
ORDER BY total_revenue DESC;


-- Payment method revenue analysis
SELECT
    payment,
    COUNT(*) AS total_transactions,
    ROUND(SUM(total)::numeric, 2) AS total_revenue
FROM public.sales_transactions
GROUP BY payment
ORDER BY total_revenue DESC;

-- SECTION 05: CUSTOMER ANALYSIS

-- Revenue by customer type
SELECT
    customer_type,
    COUNT(DISTINCT invoice_id) AS total_transactions,
    ROUND(SUM(total)::numeric, 2) AS total_revenue,
    ROUND(AVG(total)::numeric, 2) AS average_transaction_value
FROM public.sales_transactions
GROUP BY customer_type
ORDER BY total_revenue DESC;


-- Revenue by gender
SELECT
    gender,
    COUNT(DISTINCT invoice_id) AS total_transactions,
    ROUND(SUM(total)::numeric, 2) AS total_revenue
FROM public.sales_transactions
GROUP BY gender
ORDER BY total_revenue DESC;


-- Average customer rating by product category
SELECT
    product_line,
    ROUND(AVG(rating)::numeric, 2) AS average_rating
FROM public.sales_transactions
GROUP BY product_line
ORDER BY average_rating DESC;


-- Customer type revenue contribution percentage
SELECT
    customer_type,
    ROUND(SUM(total)::numeric, 2) AS total_revenue,
    ROUND(
        SUM(total)::numeric * 100 /
        NULLIF(SUM(SUM(total)) OVER ()::numeric, 0), 2
    ) AS revenue_percentage
FROM public.sales_transactions
GROUP BY customer_type
ORDER BY total_revenue DESC;

-- SECTION 06: ADVANCED BUSINESS ANALYSIS

-- Cumulative monthly revenue analysis
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', date) AS sales_month,
        SUM(total)::numeric AS monthly_revenue
    FROM public.sales_transactions
    GROUP BY DATE_TRUNC('month', date)
)
SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        SUM(monthly_revenue) OVER (ORDER BY sales_month), 2
    ) AS cumulative_revenue
FROM monthly_sales
ORDER BY sales_month;


-- Monthly revenue growth percentage
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', date) AS sales_month,
        SUM(total)::numeric AS monthly_revenue
    FROM public.sales_transactions
    GROUP BY DATE_TRUNC('month', date)
),
growth_analysis AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,
    ROUND(
        (monthly_revenue - previous_month_revenue) * 100 /
        NULLIF(previous_month_revenue, 0), 2
    ) AS growth_percentage
FROM growth_analysis
ORDER BY sales_month;


-- Product category revenue ranking
SELECT
    product_line,
    ROUND(SUM(total)::numeric, 2) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY SUM(total) DESC
    ) AS revenue_rank
FROM public.sales_transactions
GROUP BY product_line
ORDER BY revenue_rank;


-- Weekday versus weekend sales analysis
SELECT
    CASE
        WHEN EXTRACT(ISODOW FROM date) IN (6, 7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(DISTINCT invoice_id) AS total_transactions,
    ROUND(SUM(total)::numeric, 2) AS total_revenue
FROM public.sales_transactions
GROUP BY 1
ORDER BY total_revenue DESC;

-- SECTION 07: POWER BI REPORTING VIEW

CREATE OR REPLACE VIEW public.vw_powerbi_sales AS
SELECT
    invoice_id,
    branch,
    city,
    customer_type,
    gender,
    product_line,
    unit_price::numeric AS unit_price,
    quantity,
    tax_5::numeric AS tax_amount,
    total::numeric AS total_revenue,
    cogs::numeric AS cost_of_goods_sold,
    gross_income::numeric AS gross_income,
    gross_margin_percentage::numeric AS gross_margin_percentage,
    rating::numeric AS customer_rating,
    payment AS payment_method,
    date AS sales_date,
    "time" AS sales_time,
    EXTRACT(year FROM date)::integer AS sales_year,
    EXTRACT(quarter FROM date)::integer AS sales_quarter,
    EXTRACT(month FROM date)::integer AS month_number,
    to_char(date::timestamp with time zone, 'FMMonth'::text) AS month_name,
    EXTRACT(day FROM date)::integer AS day_number,
    to_char(date::timestamp with time zone, 'FMDay'::text) AS day_name,
    EXTRACT(isodow FROM date)::integer AS weekday_number,
    EXTRACT(hour FROM "time")::integer AS sales_hour,

    CASE
        WHEN EXTRACT(hour FROM "time") < 12::numeric
            THEN 'Morning'::text
        WHEN EXTRACT(hour FROM "time") < 17::numeric
            THEN 'Afternoon'::text
        ELSE 'Evening'::text
    END AS time_period,

    CASE
        WHEN EXTRACT(isodow FROM date) = ANY (ARRAY[6::numeric, 7::numeric])
            THEN 'Weekend'::text
        ELSE 'Weekday'::text
    END AS day_type,

    CASE
        WHEN rating IS NULL THEN 'Unknown'::text
        WHEN rating < 6::numeric THEN 'Low Satisfaction'::text
        WHEN rating < 8::numeric THEN 'Moderate Satisfaction'::text
        ELSE 'High Satisfaction'::text
    END AS satisfaction_level

FROM sales_transactions;

-- SECTION 08: FINAL DATA VALIDATION

-- Validate source data against Power BI reporting view

WITH source_data AS (
    SELECT
        COUNT(*) AS records,
        ROUND(SUM(total)::numeric, 2) AS revenue,
        SUM(quantity) AS units,
        ROUND(SUM(gross_income)::numeric, 2) AS income
    FROM public.sales_transactions
),
reporting_data AS (
    SELECT
        COUNT(*) AS records,
        ROUND(SUM(total_revenue), 2) AS revenue,
        SUM(quantity) AS units,
        ROUND(SUM(gross_income), 2) AS income
    FROM public.vw_powerbi_sales
)
SELECT
    s.records AS source_records,
    r.records AS reporting_records,
    s.revenue AS source_revenue,
    r.revenue AS reporting_revenue,
    s.units AS source_units,
    r.units AS reporting_units,
    s.income AS source_income,
    r.income AS reporting_income,
    CASE
        WHEN s.records = r.records
         AND s.revenue = r.revenue
         AND s.units = r.units
         AND s.income = r.income
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status
FROM source_data s
CROSS JOIN reporting_data r;