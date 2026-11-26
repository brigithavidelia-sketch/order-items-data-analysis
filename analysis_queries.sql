-- ============================================================================
-- Project: Order Items Exploratory Data Analysis (Python + PostgreSQL + Tableau)
-- Table: public.order_items_clean (43,363 cleaned rows)
-- ============================================================================

-- 1. Create Cleaned Table
DROP TABLE IF EXISTS public.order_items_clean;

CREATE TABLE public.order_items_clean (
    order_item_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    product_id VARCHAR(20) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    discount NUMERIC(5,2) NOT NULL CHECK (discount >= 0 AND discount <= 1.00)
);

-- 2. Verify Row Count & Data Integrity
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_item_id) AS unique_items,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_id) AS unique_products,
    MIN(quantity) AS min_qty,
    MAX(quantity) AS max_qty,
    MIN(discount) AS min_discount,
    MAX(discount) AS max_discount
FROM public.order_items_clean;

-- 3. Core KPI Summary
SELECT
    COUNT(*) AS total_line_items,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT product_id) AS total_products,
    ROUND(AVG(quantity)::numeric, 2) AS avg_quantity,
    ROUND((AVG(discount) * 100)::numeric, 2) AS avg_discount_pct
FROM public.order_items_clean;

-- 4. Top 10 Products Using CTE & DENSE_RANK()
WITH product_summary AS (
    SELECT
        product_id,
        COUNT(*) AS line_item_count,
        SUM(quantity) AS total_units_sold,
        ROUND((AVG(discount) * 100)::numeric, 2) AS avg_discount_pct
    FROM public.order_items_clean
    GROUP BY product_id
)
SELECT
    DENSE_RANK() OVER (ORDER BY line_item_count DESC) AS rank_by_frequency,
    product_id,
    line_item_count,
    total_units_sold,
    avg_discount_pct
FROM product_summary
ORDER BY rank_by_frequency
LIMIT 10;

-- 5. Discount Tier Segmentation Using CASE WHEN
SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount (0%)'
        WHEN discount BETWEEN 0.01 AND 0.10 THEN 'Low Discount (1%-10%)'
        ELSE 'High Discount (>10%)'
    END AS discount_tier,
    COUNT(*) AS total_items,
    ROUND((COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ())::numeric, 2) AS pct_share,
    SUM(quantity) AS total_units
FROM public.order_items_clean
GROUP BY 1
ORDER BY total_items DESC;

-- 6. Create Analytical VIEW for Tableau
CREATE OR REPLACE VIEW public.vw_order_items_tableau AS
SELECT
    order_item_id,
    order_id,
    product_id,
    quantity,
    discount,
    (discount * 100)::numeric(5,2) AS discount_pct,
    CASE WHEN discount > 0 THEN 'Discounted' ELSE 'Full Price' END AS pricing_status
FROM public.order_items_clean;