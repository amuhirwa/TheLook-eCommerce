# TheLook eCommerce Analytics Project

This dbt project models the `thelook_ecommerce` public dataset from BigQuery into a clean star schema, suitable for connecting to BI tools like Looker Studio.

## Architecture

*   **Staging**: Cleans and renames raw data from BigQuery (`stg_users`, `stg_orders`, `stg_products`, `stg_order_items`). No complex joins happen here.
*   **Intermediate**: Houses complex business logic and aggregations.
    *   `int_order_items_joined`: Joins order items with products to calculate item-level margins and COGS.
    *   `int_user_order_history`: Aggregates order data back to the user level to capture their lifetime metrics.
*   **Marts**: The star schema exposed to BI. Built as persistent tables.
    *   `fct_orders`: The core fact table. **Grain**: One row per order item. We chose the order item grain to ensure we can easily slice sales metrics by product category and brand. If we chose the `order` grain, we would lose this product-level granularity. It leverages `incremental` logic to be efficient at scale!
    *   `dim_users`: Wide dimension table including lifetime value metrics and age grouping.
    *   `dim_products`: Dimension table for all active catalog items.

## Setup Instructions

1.  Connect your dbt project to BigQuery using your Service Account JSON.
2.  Run `dbt deps` (if leveraging any packages)
3.  Run `dbt run` to build the models.
4.  Run `dbt test` to ensure data integrity (runs unique, not_null, and relationship tests).
5.  Run `dbt docs generate` and `dbt docs serve` to view the beautiful Lineage Graph! 

Next Steps:
Check out the Looker Studio Dashboard to see the impact!
