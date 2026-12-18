-- transaction_data.sql
-- OM 620 Assignment 3, Question 1 (first query)
--
-- Returns all transaction data for 2022, 2023 and 2024 plus each SKU's
-- inventory type, stocking type and unit price from sku_table.
--
-- What could go wrong, and what we do about it:
-- 1. The transactions are split into three yearly tables with the same six
--    columns. Each year gets the same SELECT with the same LEFT JOIN, and
--    UNION ALL stacks the three results. UNION would also remove rows that
--    look the same. order_id is unique, so UNION would remove nothing here
--    (500,589 rows either way), but UNION ALL keeps every order for sure.
-- 2. LEFT JOIN adds the sku_table columns on sku_number. A LEFT JOIN keeps a
--    transaction even when its SKU finds no match, so no order is lost.
-- 3. Every column in the database is stored as TEXT and missing values are
--    the text 'NA'. CAST('NA' AS INTEGER) returns 0 without any error (OM 620
--    lectures), so we use NULLIF(x, 'NA') before every CAST. NULLIF is not in
--    the slides; it is from the SQLite documentation (Core Functions,
--    https://www.sqlite.org/lang_corefunc.html#nullif): it returns NULL when x
--    is 'NA' and x otherwise. A missing value then becomes NULL instead of a
--    fake 0. order_quantity is cast to
--    INTEGER and unit_price to REAL.
-- 4. 'NA' in the join: 691 transactions have sku_number 'NA' and
--    sku_table also has 3 rows with sku_number 'NA'. A plain join would match
--    'NA' to 'NA' and create 691 x 3 = 2,073 rows with made-up attributes.
--    Joining on NULLIF(sku_number, 'NA') stops this, because NULL never
--    equals anything. Those 691 transactions are kept with NULL attributes.
-- 5. Row multiplication: sku_table has 1,249 rows for only 508 SKUs, and the
--    rows of one SKU often disagree on type and price. Nothing tells us which
--    row belongs to which transaction, so sku_number is the only join key and
--    the join repeats each transaction once for every sku_table row of its
--    SKU. The result has more rows than there are orders. We keep all rows,
--    as the question asks, and remove the repeats in the notebook.

SELECT
    transaction_data_2022.order_id,
    NULLIF(transaction_data_2022.sku_number, 'NA') AS sku_number,
    NULLIF(transaction_data_2022.manufacturing_site, 'NA') AS manufacturing_site,
    NULLIF(transaction_data_2022.division_code, 'NA') AS division_code,
    transaction_data_2022.transaction_date,
    CAST(NULLIF(transaction_data_2022.order_quantity, 'NA') AS INTEGER) AS order_quantity,
    NULLIF(sku_table.inventory_type, 'NA') AS inventory_type,
    NULLIF(sku_table.stocking_type, 'NA') AS stocking_type,
    CAST(NULLIF(sku_table.unit_price, 'NA') AS REAL) AS unit_price
FROM transaction_data_2022
LEFT JOIN sku_table
    ON NULLIF(transaction_data_2022.sku_number, 'NA') = sku_table.sku_number
UNION ALL
SELECT
    transaction_data_2023.order_id,
    NULLIF(transaction_data_2023.sku_number, 'NA') AS sku_number,
    NULLIF(transaction_data_2023.manufacturing_site, 'NA') AS manufacturing_site,
    NULLIF(transaction_data_2023.division_code, 'NA') AS division_code,
    transaction_data_2023.transaction_date,
    CAST(NULLIF(transaction_data_2023.order_quantity, 'NA') AS INTEGER) AS order_quantity,
    NULLIF(sku_table.inventory_type, 'NA') AS inventory_type,
    NULLIF(sku_table.stocking_type, 'NA') AS stocking_type,
    CAST(NULLIF(sku_table.unit_price, 'NA') AS REAL) AS unit_price
FROM transaction_data_2023
LEFT JOIN sku_table
    ON NULLIF(transaction_data_2023.sku_number, 'NA') = sku_table.sku_number
UNION ALL
SELECT
    transaction_data_2024.order_id,
    NULLIF(transaction_data_2024.sku_number, 'NA') AS sku_number,
    NULLIF(transaction_data_2024.manufacturing_site, 'NA') AS manufacturing_site,
    NULLIF(transaction_data_2024.division_code, 'NA') AS division_code,
    transaction_data_2024.transaction_date,
    CAST(NULLIF(transaction_data_2024.order_quantity, 'NA') AS INTEGER) AS order_quantity,
    NULLIF(sku_table.inventory_type, 'NA') AS inventory_type,
    NULLIF(sku_table.stocking_type, 'NA') AS stocking_type,
    CAST(NULLIF(sku_table.unit_price, 'NA') AS REAL) AS unit_price
FROM transaction_data_2024
LEFT JOIN sku_table
    ON NULLIF(transaction_data_2024.sku_number, 'NA') = sku_table.sku_number;
