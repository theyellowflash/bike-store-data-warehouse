# Bike Store Data Warehouse

A SQL Server data warehouse for a three-store bicycle retailer, with an ETL process, analysis queries and Tableau dashboards. I built it for a Business Intelligence module at Singapore Polytechnic in 2019 and 2020.

## What it does

1. Creates the operational database (9 tables) and loads it from CSV, JSON and SQL files
2. Transforms the data into a star schema with one fact table and six dimensions
3. Answers business questions about customers, products, seasons, staff and stock

```
        Staff   Store   customer
            \     |     /
             SalesFact
            /     |     \
      Product   [Time]   Orders
```

## What the data showed

Based on 1,615 orders and 4,722 order lines from 2016 to 2018:

- Total revenue after discounts was $7.69M.
- Baldwin Bikes (New York) earned $5.22M, or 68% of it. Santa Cruz earned $1.61M and Rowlett $0.87M.
- Sales peaked at $0.82M in April 2018, then fell to zero in May and never recovered.

These totals include orders of every status.

## Files

| Script | Purpose |
| --- | --- |
| `01_create_source_db.sql` | Operational database |
| `02_load_source_db.sql` | Load the source files |
| `03_create_warehouse.sql` | Star schema |
| `04_load_dimensions.sql` | Load the six dimensions, including a holiday flag |
| `05_load_sales_fact.sql` | Load the fact table |
| `06` to `10` | Top customers, top products, sales by quarter, sales by staff, restocking by store |

## Running it

Run the scripts in order on SQL Server 2017 or later, with the source files in `/data`. The dataset came from the school, so it is not included here.

## Changes since the original

I reviewed the project with AI help in 2026 and fixed several mistakes:

- **Revenue:** the discount was taken off once per order line instead of once per unit, which overstated revenue by 3.8%.
- **Orders:** the required and shipped dates were swapped, and order status was stored as a number instead of a name.
- **Holidays:** the first version missed some dates because it compared short month names. A holiday file replaces it.

The totals above were recalculated separately in Python. The corrected scripts have not yet been re-run on SQL Server.
