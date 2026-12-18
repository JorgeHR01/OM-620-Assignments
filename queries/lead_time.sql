-- lead_time.sql
-- OM 620 Assignment 3, Question 1 (second query)
--
-- Returns two columns, sku_number and leadtime, with one row for every
-- production order (observation) in leadtime_table.
--
-- leadtime is the number of days from production_initiation to
-- production_completion. SQLite has no date type, so both dates are stored
-- as text in 'YYYY-MM-DD' form. The lectures did not cover date arithmetic,
-- so we use julianday() from the SQLite documentation (Date and Time
-- Functions, https://www.sqlite.org/lang_datefunc.html). julianday() turns a
-- date into a day number, and the difference of two day numbers is the
-- number of days between the dates. Example, the first row of the table:
-- julianday('2022-01-20') - julianday('2022-01-01') = 19 days.
--
-- What could go wrong, and what we do about it:
-- 1. The dates have no time of day, so every difference is a whole number.
--    We CAST it to INTEGER only after the subtraction.
-- 2. NULLIF(x, 'NA') turns the text 'NA' into NULL. An 'NA' date would then
--    give a NULL lead time instead of a wrong number.
-- 3. 138 production orders have sku_number 'NA'. NULLIF marks them as NULL
--    so they cannot be matched to any SKU. We keep every row here and remove
--    those 138 in the notebook, where the count can be seen.

SELECT
    NULLIF(sku_number, 'NA') AS sku_number,
    CAST(julianday(NULLIF(production_completion, 'NA'))
         - julianday(NULLIF(production_initiation, 'NA')) AS INTEGER) AS leadtime
FROM leadtime_table;
