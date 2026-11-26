# Order Items Exploratory Data Analysis (Python & Google Colab)

A beginner Data Analysis portfolio project built with **Python** (`pandas`, `numpy`, `matplotlib`, `seaborn`) in **Google Colab** to clean and explore order item transactions from `order_items_raw.csv`.

## 1. Dataset Overview
The raw dataset `order_items_raw.csv` contains line-item records across orders with the following structure:
- **Initial size:** 43,367 rows and 5 columns (`order_item_id`, `order_id`, `product_id`, `quantity`, `discount`)
- **Entity coverage:** 20,000 unique orders (`order_id`) and 500 unique products (`product_id`)
- **Completeness:** No missing values (`0` nulls) across any columns

## 2. Data Cleaning Process
Before running exploratory analysis, data quality checks and anomaly handling were applied:
- **Duplicate ID:** Removed **1 duplicate row** for `order_item_id` `OI0000223` (keeping the first occurrence).
- **Invalid `quantity` values:** Separated **2 rows** with `quantity = -1` (indicating returns or data entry errors) so normal purchase records (`quantity > 0`) are analyzed cleanly.
- **Extreme discount:** Excluded **1 row** with a `discount` value of `1.25` (125%) as commercially invalid.
- **Cleaned output:** Retained **43,363 clean rows** (`order_items_cleaned.csv`).

## 3. Key Insights
- **Quantity pattern:** Average item quantity per row is **1.75** (median **1.0**). Around **55.02%** of line items are purchased at a quantity of `1`, with a maximum of `5`.
- **Discount usage:** Average discount is **7.14%**. Roughly **56.99%** of line items include a discount (typically between **5% and 20%**), while **43.01%** have no discount (`0%`).
- **Most frequent product:** `P0410` appears most often in order item records (**116 times**).

## 4. Limitations & Next Steps
- **Data limitations:** The dataset does not include unit prices (`unit_price`) or transaction timestamps (`order_date`), so monetary revenue and time-based trends cannot be calculated directly.
- **Future work:** Join (`merge`) the cleaned order items with *orders* and *products* tables (when available) to calculate net revenue, average order value (AOV), and sales trends over time.

## 5. Repository Structure
- `order_items_portfolio_analysis.ipynb` — Google Colab notebook containing data cleaning code, visualizations, and written findings.
- `order_items_cleaned.csv` — Cleaned dataset ready for downstream analysis.
- `README.md` — Project overview and documentation.
