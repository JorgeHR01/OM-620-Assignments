# OM 620 | Assignments 1 and 2

We combined [Assignment 1 and Assignment 2](assignments_1_and_2.ipynb) in one Python notebook. The question numbers start over in Assignment 2. You can search for **OM 620 Assignment 2** to go directly to the safety stock calculation.

## Where to find each part of the analysis

| Assignment | What we did |
| --- | --- |
| Assignment 1, Questions 1 and 2 | Compared the column names with the metadata and checked the lead times, prices, quantities, and repeated transactions. |
| Assignment 1, Questions 3 and 4 | Addressed the missing values and used each manufacturing site's prefix to add the country. |
| Assignment 1, Question 5 | Filtered for finished goods made to stock and ranked the transactions by quantity and sales value. |
| Assignment 2, Question 1 | Used absolute order quantities and summarized order quantities and lead times for each SKU. |
| Assignment 2, Questions 2 and 3 | Calculated safety stock for three service levels and compared the highest, lowest, and average estimates at 95%. |
| Assignment 2, Side Quest | Used the observed order quantities to compare the empirical estimates with the normal model. |

## Running the notebook

1. Download the entire repository so the [data folder](../data/) and the notebook folder are next to each other.
2. Open `assignments_1_and_2.ipynb` in VS Code or Jupyter. Select a Python environment with pandas, NumPy, and SciPy.
3. Run the cells in order from the `notebook` folder. Both input paths start with `../data/`, which takes you up one folder and into the data folder.
4. Check the number of transactions at the end of Assignment 1. You should have 267,212 transactions. After grouping them in Assignment 2, you should have 375 rows.

We loaded the original data again at the beginning of Assignment 2 so we could apply the feedback on negative order quantities and keep the original Assignment 1 results.

[Back to the safety stock calculation](../README.md)
