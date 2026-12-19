SELECT current_database();

CREATE SCHEMA retail;

SELECT schema_name
FROM information_schema.schemata
WHERE schema_name = 'retail';


CREATE TABLE retail.sales (
    sale_id VARCHAR(20),
    sale_date DATE,
    customer_id VARCHAR(20),
    product_id VARCHAR(20),
    product_category VARCHAR(50),
    store_id VARCHAR(20),
    region VARCHAR(50),
    quantity_sold INTEGER,
    unit_price NUMERIC(12,2),
    payment_method VARCHAR(50),
    returned BOOLEAN,
    total_sale_amount NUMERIC(14,2)
);


SELECT *
FROM retail.sales;

SELECT
    ordinal_position,
    column_name,
    data_type,
    character_maximum_length,
    numeric_precision,
    numeric_scale
FROM information_schema.columns
WHERE table_schema = 'retail'
AND table_name = 'sales'
ORDER BY ordinal_position;

SELECT COUNT(*) AS total_records
FROM retail.sales;

ALTER TABLE retail.sales
ADD CONSTRAINT pk_sales
PRIMARY KEY (sale_id);


ALTER TABLE retail.sales
    ALTER COLUMN sale_date SET NOT NULL,
    ALTER COLUMN customer_id SET NOT NULL,
    ALTER COLUMN product_id SET NOT NULL,
    ALTER COLUMN product_category SET NOT NULL,
    ALTER COLUMN store_id SET NOT NULL,
    ALTER COLUMN region SET NOT NULL,
    ALTER COLUMN quantity_sold SET NOT NULL,
    ALTER COLUMN unit_price SET NOT NULL,
    ALTER COLUMN payment_method SET NOT NULL,
    ALTER COLUMN returned SET NOT NULL,
    ALTER COLUMN total_sale_amount SET NOT NULL;

ALTER TABLE retail.sales
ADD CONSTRAINT chk_quantity_positive
CHECK (quantity_sold > 0);

ALTER TABLE retail.sales
ADD CONSTRAINT chk_price_positive
CHECK (unit_price > 0);

ALTER TABLE retail.sales
ADD CONSTRAINT chk_amount_positive
CHECK (total_sale_amount > 0);

ALTER TABLE retail.sales
ADD CONSTRAINT chk_sales_calculation
CHECK (
    total_sale_amount = quantity_sold * unit_price
);

--Step 06 — Add Categorical Constraints
--06.01 — Region Validation
ALTER TABLE retail.sales
ADD CONSTRAINT chk_valid_region
CHECK (
    region IN ('North', 'South', 'East', 'West')
);
--06.02 — Product Category Validation
ALTER TABLE retail.sales
ADD CONSTRAINT chk_valid_category
CHECK (
    product_category IN (
        'Electronics',
        'Grocery',
        'Clothing',
        'Home',
        'Toys'
    )
);

--06.03 — Payment Method Validation
ALTER TABLE retail.sales
ADD CONSTRAINT chk_valid_payment
CHECK (
    payment_method IN (
        'Credit Card',
        'Net Banking',
        'UPI',
        'Cash'
    )
);

--Step 07 — Verify All Named Constraints

SELECT
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'retail'
AND table_name = 'sales'
AND (
    constraint_name LIKE 'chk_%'
    OR constraint_name = 'pk_sales'
)
ORDER BY constraint_type, constraint_name;

--Step 08 — Verify NOT NULL Constraints
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'retail'
AND table_name = 'sales'
ORDER BY ordinal_position;

--Step 01 — Verify Table Before Import
SELECT COUNT(*) AS total_records
FROM retail.sales;


SELECT COUNT(*) AS total_records
FROM retail.sales;

SELECT *
FROM retail.sales
ORDER BY sale_id
LIMIT 5;

--Phase 04 | Task 04.07 — SQL Data Validation
--Step 01 — Validate Record Count & Unique IDs

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT sale_id) AS unique_sale_ids
FROM retail.sales;

--Step 02 — Validate Missing Values
SELECT COUNT(*) AS records_with_null
FROM retail.sales
WHERE sale_id IS NULL
   OR sale_date IS NULL
   OR customer_id IS NULL
   OR product_id IS NULL
   OR product_category IS NULL
   OR store_id IS NULL
   OR region IS NULL
   OR quantity_sold IS NULL
   OR unit_price IS NULL
   OR payment_method IS NULL
   OR returned IS NULL
   OR total_sale_amount IS NULL;

--Step 03 — Validate Duplicate Sale IDs
SELECT
    sale_id,
    COUNT(*) AS duplicate_count
FROM retail.sales
GROUP BY sale_id
HAVING COUNT(*) > 1;
--Step 04 — Validate Blank Text Values
SELECT COUNT(*) AS records_with_blanks
FROM retail.sales
WHERE TRIM(sale_id) = ''
   OR TRIM(customer_id) = ''
   OR TRIM(product_id) = ''
   OR TRIM(product_category) = ''
   OR TRIM(store_id) = ''
   OR TRIM(region) = ''
   OR TRIM(payment_method) = '';

--Step 05 — Validate Numerical Values
SELECT COUNT(*) AS invalid_numeric_records
FROM retail.sales
WHERE quantity_sold <= 0
   OR unit_price <= 0
   OR total_sale_amount <= 0;

--Step 06 — Validate Sales Amount Calculation
SELECT
    sale_id,
    quantity_sold,
    unit_price,
    total_sale_amount,
    quantity_sold * unit_price AS calculated_amount
FROM retail.sales
WHERE total_sale_amount != quantity_sold * unit_price;

--Step 07 — Validate Date Range
SELECT
    MIN(sale_date) AS earliest_sale_date,
    MAX(sale_date) AS latest_sale_date
FROM retail.sales;
--Step 08 — Validate Unique Business Entities
SELECT
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT product_id) AS unique_products,
    COUNT(DISTINCT store_id) AS unique_stores,
    COUNT(DISTINCT region) AS unique_regions,
    COUNT(DISTINCT product_category) AS unique_categories,
    COUNT(DISTINCT payment_method) AS unique_payment_methods
FROM retail.sales;

--Step 09 — Validate Return Status
SELECT
    returned,
    COUNT(*) AS total_records
FROM retail.sales
GROUP BY returned;

SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE WHEN returned = TRUE THEN 1 ELSE 0 END
    ) AS returned_records,

    SUM(
        CASE WHEN returned = FALSE THEN 1 ELSE 0 END
    ) AS non_returned_records

FROM retail.sales;

--Step 10 — Validate Existing Mapping Inconsistencies
SELECT
    store_id,
    COUNT(DISTINCT region) AS region_count
FROM retail.sales
GROUP BY store_id
HAVING COUNT(DISTINCT region) > 1;

--Product-Category Consistency
SELECT
    product_id,
    COUNT(DISTINCT product_category) AS category_count
FROM retail.sales
GROUP BY product_id
HAVING COUNT(DISTINCT product_category) > 1;

--Step 02 — Calculate PostgreSQL Reference Values
SELECT
    COUNT(*) AS total_records,
    SUM(quantity_sold) AS total_quantity,
    SUM(total_sale_amount) AS gross_revenue,
    SUM(CASE WHEN returned = TRUE THEN 1 ELSE 0 END) AS returned_records,
    ROUND(AVG(total_sale_amount), 2) AS average_sale_amount
FROM retail.sales;


--Step 03 — Category-Level Reconciliation
SELECT
    product_category,
    COUNT(*) AS total_records,
    SUM(quantity_sold) AS total_quantity,
    SUM(total_sale_amount) AS gross_revenue
FROM retail.sales
GROUP BY product_category
ORDER BY product_category;

--Step 04 — Region-Level Reconciliation
SELECT
    region,
    COUNT(*) AS total_records,
    SUM(quantity_sold) AS total_quantity,
    SUM(total_sale_amount) AS gross_revenue
FROM retail.sales
GROUP BY region
ORDER BY region;

--Step 05 — Return Amount Reconciliation
SELECT
    returned,
    SUM(total_sale_amount) AS total_amount
FROM retail.sales
GROUP BY returned
ORDER BY returned;



--Step 03 — Learn Date Extraction
SELECT
    sale_date,
    EXTRACT(YEAR FROM sale_date) AS sale_year,
    EXTRACT(QUARTER FROM sale_date) AS sale_quarter,
    EXTRACT(MONTH FROM sale_date) AS sale_month
FROM retail.sales
LIMIT 5;


--03.02 — DATE_TRUNC()
SELECT
    sale_date,
    DATE_TRUNC('month', sale_date)::DATE AS month_start,
    DATE_TRUNC('quarter', sale_date)::DATE AS quarter_start
FROM retail.sales
LIMIT 5;

--03.03 — TO_CHAR()
SELECT
    sale_date,
    TO_CHAR(sale_date, 'FMMonth') AS month_name,
    TO_CHAR(sale_date, 'FMDay') AS day_name
FROM retail.sales
LIMIT 5;

--Step 04 — Create the Reporting View
CREATE VIEW retail.vw_sales_analysis AS

SELECT
    s.*,

    EXTRACT(YEAR FROM sale_date)::INTEGER AS sale_year,

    EXTRACT(QUARTER FROM sale_date)::INTEGER AS sale_quarter,

    EXTRACT(MONTH FROM sale_date)::INTEGER AS sale_month,

    TO_CHAR(sale_date, 'FMMonth') AS month_name,

    DATE_TRUNC('month', sale_date)::DATE AS month_start,

    DATE_TRUNC('quarter', sale_date)::DATE AS quarter_start,

    TO_CHAR(sale_date, 'FMDay') AS day_name,

    CASE
        WHEN returned = TRUE THEN 1
        ELSE 0
    END AS return_flag,

    CASE
        WHEN returned = TRUE THEN total_sale_amount
        ELSE 0
    END AS returned_sales_amount,

    CASE
        WHEN returned = FALSE THEN total_sale_amount
        ELSE 0
    END AS non_returned_sales_amount

FROM retail.sales AS s;

--Step 05 — Verify Reporting View
SELECT *
FROM retail.vw_sales_analysis
ORDER BY sale_id
LIMIT 5;

SELECT COUNT(*) AS total_records
FROM retail.vw_sales_analysis;

SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'retail'
AND table_name = 'vw_sales_analysis';

--Step 06 — Validate Reporting View Calculations
SELECT
    COUNT(*) AS total_records,
    SUM(quantity_sold) AS total_quantity,
    SUM(total_sale_amount) AS gross_revenue,
    SUM(return_flag) AS returned_records,
    SUM(returned_sales_amount) AS returned_sales_amount,
    SUM(non_returned_sales_amount) AS non_returned_sales_amount,

    SUM(total_sale_amount)
    - SUM(returned_sales_amount)
    - SUM(non_returned_sales_amount) AS amount_difference

FROM retail.vw_sales_analysis;


--Step 01 — Final Database Verification
SELECT
    current_database() AS database_name,
    current_user AS database_user,
    CURRENT_DATE AS verification_date;

--Step 02 — Verify Database Objects
SELECT
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
WHERE table_schema = 'retail'
ORDER BY table_name;

-- Step 03 — Final Table vs. View Reconciliation
SELECT
    'Base Table' AS data_source,
    COUNT(*) AS total_records,
    COUNT(DISTINCT sale_id) AS unique_sales,
    SUM(quantity_sold) AS total_quantity,
    SUM(total_sale_amount) AS gross_revenue
FROM retail.sales

UNION ALL

SELECT
    'Reporting View' AS data_source,
    COUNT(*) AS total_records,
    COUNT(DISTINCT sale_id) AS unique_sales,
    SUM(quantity_sold) AS total_quantity,
    SUM(total_sale_amount) AS gross_revenue
FROM retail.vw_sales_analysis;

--
















