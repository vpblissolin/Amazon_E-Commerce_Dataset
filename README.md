#  Amazon E-Commerce Marketplace — SQL Data Analysis 

##  Project Overview
This repository contains an end-to-end **SQL exploratory and business performance analysis** of an Amazon UK e-commerce marketplace dataset [0.1.7]. The goal of this project is to evaluate overall revenue and profitability, uncover seasonal and promotional trends, examine customer purchasing and payment behaviors, and identify operational friction across shipping modes and order statuses [0.1.7].

* **Dataset Source:** [Amazon E-Commerce Marketplace Dataset on Kaggle](https://www.kaggle.com/datasets/tundesundayadebayo/amazon-e-commerce-marketplace-dataset) [0.1.8]
* **Database Engine:** PostgreSQL
* **Tools Used:** PostgreSQL, pgAdmin 4, VS Code (SQLTools)

---

##  About the Dataset (`orders.csv`)

### Dataset Scope & Granularity
* **Grain:** Each row represents a single **order line item** (`order_item_id`) within a customer order (`order_id`) [0.1.7]. A single `order_id` can contain multiple line items [0.1.7].
* **Date Range:** **January 1, 2026 – October 31, 2026** (10 months of transactional data) [0.1.7].
* **Currency:** British Pounds (**GBP / £**) [0.1.7].
* **Volume:** **4,352 order items** across **3,200 unique orders**, **785 unique customers**, and **20 unique product SKUs** (`AMZ-1001` through `AMZ-6002`) [0.1.7].

---

###  Data Dictionary (`orders` Table)

| Column Name | Data Type | Description | Example Values |
| :--- | :--- | :--- | :--- |
| `order_item_id` | `VARCHAR(15)` | **Primary Key.** Unique identifier for each line item in an order [0.1.7]. | `ITEM-01850`, `ITEM-01526` [0.1.7] |
| `order_id` | `VARCHAR(15)` | Identifier for the customer checkout order (groups multi-item baskets) [0.1.7]. | `ORD-01353`, `ORD-00696` [0.1.7] |
| `order_date` | `DATE` | Date the order was placed (`YYYY-MM-DD`) [0.1.7]. | `2026-01-01` to `2026-10-31` [0.1.7] |
| `customer_id` | `VARCHAR(15)` | Unique identifier for the customer (`C-0001` to `C-0800`) [0.1.7]. | `C-0455`, `C-0237` [0.1.7] |
| `product_id` | `VARCHAR(15)` | Unique identifier for the purchased product SKU [0.1.7]. | `AMZ-1001`, `AMZ-6002` [0.1.7] |
| `quantity` | `INT` | Number of units purchased for that line item (`1` to `3`) [0.1.7]. | `1`, `2`, `3` [0.1.7] |
| `unit_list_price_gbp` | `DECIMAL(10,2)` | Original retail catalog price per unit in GBP [0.1.7]. | `21.99`, `84.99`, `149.00` [0.1.7] |
| `discount_pct` | `INT` | Promotional discount percentage applied (`0%` to `30%`) [0.1.7]. | `0`, `5`, `10`, `15`, `20`, `25`, `30` [0.1.7] |
| `unit_selling_price_gbp` | `DECIMAL(10,2)` | Final unit price paid after applying `discount_pct` [0.1.7]. | `21.99`, `62.99`, `119.20` [0.1.7] |
| `shipping_mode` | `VARCHAR(30)` | Delivery service tier selected for the shipment [0.1.7]. | `Next-Day Prime`, `Standard Delivery`, `Standard`, `Same-Day`, `Next-Day Express` [0.1.7] |
| `shipping_fee_gbp` | `DECIMAL(10,2)` | Shipping charge billed to the line item (`£0.00` for Prime/Same-Day/bundled items) [0.1.7]. | `0.00`, `2.99`, `4.99` [0.1.7] |
| `payment_method` | `VARCHAR(50)` | Payment instrument used at checkout [0.1.7]. | `Credit/Debit Card`, `Apple Pay / Digital Wallet`, `Gift Card Balance`, `Buy Now Pay Later` [0.1.7] |
| `order_status` | `VARCHAR(20)` | Fulfillment outcome of the order item [0.1.7]. | `Delivered`, `Returned`, `Cancelled` [0.1.7] |
| `total_revenue_gbp` | `DECIMAL(10,2)` | Gross line-item revenue (`quantity * unit_selling_price_gbp + shipping_fee_gbp`) [0.1.7]. | `24.98`, `169.98` [0.1.7] |
| `total_cost_gbp` | `DECIMAL(10,2)` | Total product cost of goods sold (`quantity * unit_cost_gbp`) [0.1.7]. | `8.00`, `36.00`, `62.00` [0.1.7] |
| `net_profit_gbp` | `DECIMAL(10,2)` | Net line-item profit after product and fulfillment costs [0.1.7]. | `15.48`, `50.48` [0.1.7] |
| `customer_rating` | `DECIMAL(2,1)` | Post-delivery customer review score (`1.0` to `5.0`, nullable) [0.1.7]. | `1.0`, `2.0`, `3.0`, `4.0`, `5.0`, `NULL` [0.1.7] |

---

##  Notable Data Characteristics & Cleaning Notes
When querying this dataset, the following structural patterns were identified and handled in SQL:
1. **Shipping Mode Naming Variations:** Standard shipping appears under two labels—`Standard Delivery` (typically carrying a `£2.99` fee on the primary item) and `Standard` (`£0.00` fee) [0.1.7]. Queries normalize both values using `IN ('Standard', 'Standard Delivery')` [0.1.7].
2. **Multi-Item Order Shipping Allocation:** On multi-item orders (`ORD-...`), shipping fees (`£2.99` or `£4.99`) are charged once on the first line item while secondary line items in the same order carry `£0.00` shipping [0.1.7].
3. **Promotional Spike (July 2026):** Between **July 13–17, 2026**, order volume surges and deep discounts (`15%–30%`) appear across the catalog, simulating an **Amazon Prime Day** sales event [0.1.7].
4. **Missing Customer Ratings (`NULL`):** Roughly two-thirds of order items do not have a customer rating (`NULL`), and `Cancelled` orders never receive ratings [0.1.7].

---
