Note: These tables in the insights.md file is created by copying and pasting the output tables from sql queries in csv format in VS code and converted into markdown file recognizable tables using an extension (Markdown Table by Takumi Ishii) from VS code.


##  Key Business Insights

### 1. Overall Business Performance
| total_orders_items | total_orders | total_customers | units_sold | total_cost | total_net_profit | profit_margin_percentage |
| :----------------- | :----------- | :-------------- | :--------- | :--------- | :--------------- | :----------------------- |
| 4352               | 3200         | 785             | 5070       | 205243.18  | 113026.18        | 55.07                    |

> **Key Takeaway:** Across **3,200 orders** (`4,352` order items and `5,070` total units sold) from **785 unique customers**, the store generated **£205,243.18** in total revenue and **£113,026.18** in net profit, maintaining a strong **55.07%** profit margin (~1.36 items, 1.58 units, and £64.14 revenue per order, with an average of 4.08 orders per customer).

---

### 2. Monthly sales and profitability analysis
| sales_month | total_orders | units_sold | monthly_revenue | monthly_profit |
| :---------- | :----------- | :--------- | :-------------- | :------------- |
| 1           | 303          | 463        | 19268.91        | 10736.91       |
| 2           | 293          | 477        | 18866.80        | 10522.30       |
| 3           | 300          | 473        | 18280.74        | 10229.74       |
| 4           | 288          | 450        | 19146.60        | 10813.60       |
| 5           | 307          | 495        | 20394.55        | 11399.05       |
| 6           | 287          | 453        | 17935.71        | 10105.21       |
| 7           | 532          | 852        | 32563.58        | 16520.58       |
| 8           | 276          | 429        | 18500.39        | 10307.89       |
| 9           | 279          | 433        | 17640.77        | 9803.27        |
| 10          | 335          | 545        | 22645.13        | 12587.63       |

> **Key Takeaway:** **July (Month 7)** was the clear peak, surging to **532 orders** and **£32,563.58** in revenue (**15.87%** of total 10-month revenue, driven by Prime Day promotions), though heavier promotional discounting compressed July's profit margin to **50.73%** compared to ~55–56% in non-promotional months. **October** ranked second (**£22,645.13**), while **September** recorded the lowest revenue (**£17,640.77**) and profit (**£9,803.27**).

---

### 3. Order status analysis
| order_status | total_orders | percentage_of_orders |
| :----------- | :----------- | :------------------- |
| Delivered    | 2964         | 92.00                |
| Returned     | 363          | 11.00                |
| Cancelled    | 85           | 2.00                 |

> **Key Takeaway:** Fulfillment reliability is high, with **2,964 orders (~92%)** successfully delivered. However, **363 orders (~11%)** were returned and **85 orders (~2%)** were cancelled—representing significant post-purchase friction and revenue leakage. *(Note: Multi-item orders with mixed line-item statuses appear across more than one status bucket.)*

---

### 4. Payment method analysis by customer, shipping mode and money movement

#### A. By customers
| payment_method             | total_revenue | total_cost | total_net_profit |
| :------------------------- | :------------ | :--------- | :--------------- |
| Credit/Debit Card          | 117847.31     | 47636.00   | 64928.31         |
| Apple Pay / Digital Wallet | 49996.25      | 20268.00   | 27518.25         |
| Gift Card Balance          | 21225.24      | 8535.00    | 11729.74         |
| Buy Now Pay Later          | 16174.38      | 6592.00    | 8849.88          |

#### B. By shipping mode
| payment_method             | total_revenue | total_cost | total_net_profit |
| :------------------------- | :------------ | :--------- | :--------------- |
| Credit/Debit Card          | 117847.31     | 47636.00   | 64928.31         |
| Apple Pay / Digital Wallet | 49996.25      | 20268.00   | 27518.25         |
| Gift Card Balance          | 21225.24      | 8535.00    | 11729.74         |
| Buy Now Pay Later          | 16174.38      | 6592.00    | 8849.88          |

#### C. By money movement
| payment_method             | total_revenue | total_cost | total_net_profit |
| :------------------------- | :------------ | :--------- | :--------------- |
| Credit/Debit Card          | 117847.31     | 47636.00   | 64928.31         |
| Apple Pay / Digital Wallet | 49996.25      | 20268.00   | 27518.25         |
| Gift Card Balance          | 21225.24      | 8535.00    | 11729.74         |
| Buy Now Pay Later          | 16174.38      | 6592.00    | 8849.88          |

> **Key Takeaway:** **Credit/Debit Card** is the dominant payment method, generating **£117,847.31** in revenue (**57.42%** of total sales) and **£64,928.31** in net profit, followed by **Apple Pay / Digital Wallet** at **£49,996.25** (**24.36%**). Together, cards and digital wallets drive **81.78%** of all revenue, while profit margins remain remarkably consistent across every payment method (**54.7% – 55.3%**).

---

### 5. Discount analysis
| discount_pct | total_order_items | units_sold | avg_selling_price | total_revenue | total_profit |
| :----------- | :---------------- | :--------- | :---------------- | :------------ | :----------- |
| 0            | 3053              | 3555       | 41.23             | 148633.69     | 84402.69     |
| 5            | 366               | 430        | 39.70             | 17607.98      | 9568.48      |
| 10           | 336               | 385        | 36.32             | 14568.87      | 7606.87      |
| 15           | 299               | 358        | 33.86             | 12441.66      | 6140.66      |
| 20           | 170               | 199        | 34.40             | 7214.82       | 3349.32      |
| 25           | 87                | 96         | 30.28             | 2893.32       | 1219.82      |
| 30           | 41                | 47         | 37.16             | 1882.84       | 738.34       |

> **Key Takeaway:** Full-price orders (**0% discount**) generate **72.42%** of total revenue (**£148,633.69**) and **74.68%** of net profit (**£84,402.69**) at a **56.79%** margin. Higher discounts do **not** increase basket size per line item (remaining flat at **~1.15–1.16 units/item** across all tiers), while steep discounts sharply compress profit margins—dropping to **39.21%** at the **30% discount** tier.

---

### 6. Customer satisfaction analysis
| average_rating | rated_order_items | positive_ratings | medium_rating | low_ratings |
| :------------- | :---------------- | :--------------- | :------------ | :---------- |
| 4.14           | 1396              | 1103             | 160           | 133         |

> **Key Takeaway:** Overall customer satisfaction is strong with an average rating of **4.14 / 5.00**. Among the **1,396 rated order items** (**32.08%** of all line items), **79.01% (`1,103`)** are positive (`4.0–5.0`), outnumbering low ratings (`1.0–2.0`, **9.53%** or `133` items) by more than **8 to 1**, while **67.92% (`2,956`)** of order items remain unrated.

---

### 7. Customer performance analysis
| customer_id | total_orders | units_purchased | total_revenue | total_profit |
| :---------- | :----------- | :-------------- | :------------ | :----------- |
| C-0363      | 9            | 19              | 1242.52       | 675.02       |
| C-0609      | 5            | 13              | 1036.99       | 609.99       |
| C-0094      | 6            | 16              | 954.97        | 520.47       |
| C-0510      | 7            | 13              | 948.48        | 544.48       |
| C-0647      | 8            | 15              | 938.90        | 543.40       |
| C-0633      | 12           | 15              | 895.58        | 516.58       |
| C-0381      | 8            | 12              | 851.91        | 470.41       |
| C-0204      | 8            | 15              | 788.85        | 424.85       |
| C-0656      | 8            | 15              | 757.59        | 443.09       |
| C-0734      | 10           | 18              | 752.97        | 398.47       |
| C-0192      | 6            | 14              | 730.98        | 416.48       |
| C-0080      | 3            | 10              | 721.50        | 388.50       |
| C-0478      | 9            | 19              | 720.01        | 397.01       |
| C-0124      | 8            | 17              | 707.13        | 387.13       |
| C-0501      | 5            | 9               | 688.24        | 368.24       |
| C-0616      | 8            | 15              | 683.38        | 404.88       |
| C-0446      | 8            | 18              | 664.07        | 366.07       |
| C-0463      | 8            | 13              | 659.04        | 381.04       |
| C-0393      | 8            | 11              | 656.31        | 384.81       |
| C-0719      | 7            | 13              | 656.30        | 384.80       |

> **Key Takeaway:** Top customers demonstrate strong repeat purchasing—averaging **7.55 orders** each (led by **`C-0633`** with **12 orders** and **`C-0363`** with **£1,242.52** in revenue and **£675.02** in profit). Together, these **top 20 buyers** (**2.55%** of the customer base) account for **£16,055.72** (**7.82%**) of total revenue and **£9,025.72** (**7.99%**) of total net profit, showing healthy revenue distribution without over-reliance on a tiny group of accounts.
