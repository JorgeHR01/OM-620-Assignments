# OM 620 | Safety Stock Calculation

This repository contains my group's three assignments for OM 620, Tools and Technologies for Analytics, at California State University San Marcos, Fall 2026. We wanted to determine how much safety stock to keep on hand for each finished product made to stock.

In Assignment 1, we cleaned the transaction data and identified which orders to include. In Assignment 2, we used those orders to calculate safety stock for **375 SKUs at service levels of 75%, 90%, and 95%**. In Assignment 3, we used SQL and Python to analyze a separate dataset. We calculated safety stock for **281 SKUs** based on how much daily demand and production lead time varied for each product.

| File | What you can open here |
| --- | --- |
| [Assignments 1 and 2](notebook/assignments_1_and_2.ipynb) | Our combined Python notebook, including the code, results, and commentary for each question |
| [Assignment 3](notebook/assignment_3.ipynb) | Our Python notebook for analyzing daily demand and production lead times with data from SQLite |
| [Transaction data](data/transaction_data.csv) | The original transaction records for Assignments 1 and 2 |
| [Metadata](data/meta_data.csv) | The column names and descriptions provided with our dataset |

## Assignment 1 — Cleaning and exploring the transactions

### Step 1. Checking the column names and values (Questions 1 and 2)

We started with 728,463 transaction records. We compared the nine column names with the [metadata](data/meta_data.csv) and corrected the three that did not match. We then used `describe()` to check the order quantities, unit prices, and lead times.

One of the results that stood out was a maximum lead time of 2,800 days. For example, SKU `A963AFB6` had a lead time of 2,800 days for one transaction and 28 days for its other 1,728 transactions. Leaving the 2,800 days in our calculation would have increased the average lead time and, in turn, the safety stock for this SKU. We corrected ten lead times from 1,400, 2,100, and 2,800 days to 14, 21, and 28 days, respectively. We also corrected ten negative unit prices.

### Step 2. Addressing missing values and adding the country (Questions 3 and 4)

Since we needed to calculate safety stock for each SKU, we removed 4,109 rows that were missing a SKU number. This left us with **724,354 transactions**.

We kept orders that were missing a manufacturing site or division since we could still use their order quantities and lead times. We filled missing categorical values with `Unknown` and used the first two letters of each available manufacturing site code to identify the country.

### Step 3. Filtering for finished goods made to stock (Question 5)

We filtered the cleaned data to finished goods (`FG`) designated as make to stock (`MTS`). This left us with **267,212 transactions for 375 SKUs**, across 18 known manufacturing sites and 54 known divisions.

We also ranked the transactions by order quantity and total sales value. We calculated sales by multiplying the unit price by the order quantity. The largest transaction in both rankings was a 208-unit order worth $210,038.65.

## Assignment 2 — Estimating safety stock by SKU

### Step 4. Summarizing order quantities and lead times (Question 1)

In Assignment 1, we initially assumed the negative order quantities could be returns and kept their original signs for the rankings. Following our professor's feedback, we used the absolute value of the order quantities for the safety stock calculation. This affected 13,214 of the 267,212 transactions. We kept the zero quantities and repeated records.

We then grouped the transactions by `sku_number` and calculated the minimum, maximum, average, median, variance, and standard deviation of order quantity, along with the average lead time. This took us from 267,212 transaction rows to **375 rows, one for each SKU**.

### Step 5. Calculating safety stock at each service level (Question 2)

For each SKU, we multiplied the standard deviation of its order quantities by the square root of its average lead time in days and the z-score for the selected service level. We repeated the calculation for all three service levels.

For the empirical method, we used each SKU's actual order quantities. At the 95% service level, for example, we subtracted the average order quantity from the 95th percentile and multiplied the difference by the square root of the average lead time.

| Target service level | Mean safety stock per SKU, normal model (units) | Mean safety stock per SKU, empirical method (units) |
| --- | ---: | ---: |
| 75% | 43.64 | 41.32 |
| 90% | 82.92 | 79.78 |
| 95% | 106.42 | 103.06 |

### Step 6. Comparing the results at the 95% service level (Question 3 and Side Quest)

At the 95% service level, the normal model gave us an average of **106.42 units per SKU**. However, the median was only 46.91 units. If we used the average for every SKU, 153 SKUs would have less safety stock than we calculated for them and the remaining 222 would have more.

| SKU | Standard deviation of order quantity (units) | Average lead time (days) | Safety stock (units) |
| --- | ---: | ---: | ---: |
| `FE8A9BBE` | 5.35 | 14.00 | 32.94 |
| `084B19C4` | 42.14 | 25.95 | 353.14 |

We also checked whether the 1,445 zero-quantity orders affected our results. Excluding them lowered the average from 106.42 to 105.58 units and kept the same two SKUs at the extremes.

One result that stood out was the difference between the two estimates for `084B19C4`. The empirical method gave us 279.63 units compared with 353.14 units under the normal model. When we went back to the transactions for this SKU, orders with a 14-day lead time averaged 9.72 units, compared with 23.12 units for 21 days and 90.78 units for 28 days.

Given how much the order quantities varied for the same SKU, we would consider calculating safety stock separately for each lead time. We also wanted to see how using daily demand would affect the results, since we measured lead time in days.

## Assignment 3 — Calculating safety stock with SQL and Python

### Step 7. Checking the SQL results (Questions 1 and 2)

We ran two queries against the [SQLite database](data/inventory_management.db) and loaded the results into pandas. The [transaction query](queries/transaction_data.sql) combined the orders from 2022 through 2024 and looked up each SKU's inventory type, stocking type, and unit price. The [lead time query](queries/lead_time.sql) calculated the number of days between the start and completion of each production order.

The transaction query returned 1,929,155 rows for 500,589 orders because a SKU could have several matching records. For example, one 101-unit order for `DA719E27` appeared nine times. We included a SKU if at least one record identified it as a finished good made to stock. We then counted each order ID once, leaving **381,797 orders for 281 SKUs**. Counting the repeated rows would have overstated demand for these products by about 78%.

### Step 8. Calculating safety stock using daily demand (Question 3)

We added up each SKU's order quantities by day and counted days without orders as zero demand. We then calculated the average and standard deviation of daily demand and production lead time for each SKU.

| Target service level | Mean safety stock per SKU (units) |
| --- | ---: |
| 80% | 323.70 |
| 90% | 492.90 |
| 95% | 632.63 |

At the 95% service level, the median was **176.61 units**. We also tested how the estimates changed when we measured demand per order. For `0F77CE34`, the estimate was **230.81 units** using demand per order and **2,121.05 units** using daily demand. This product averaged 5.61 orders a day, so a single order represented only part of a typical day’s demand.

## Running the notebook

Keep the [data](data/), [notebook](notebook/), and [queries](queries/) folders next to each other. Open either notebook in VS Code or Jupyter with pandas, NumPy, and SciPy installed. Run the cells in order from the `notebook` folder.

The original Assignment 3 submission used a folder named `notebooks`. In this repository, both notebooks share the `notebook` folder. Assignment 3 reads the SQLite database from `../data` and the two SQL files from `../queries`.

## Group members and references

Daniel Ramirez, Diego Holguin, Jorge Hernandez Ramirez, and Suleiman Sahawneh completed these assignments. We used the transaction data, metadata and SQLite database provided for OM 620. Both notebooks include our references.

[Back to my portfolio project](https://jorgehr01.github.io/om620_assignments/)
