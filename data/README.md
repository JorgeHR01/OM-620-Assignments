# OM 620 | Transaction data

We used the same two files for Assignments 1 and 2. We made the changes to the data in our [Python notebook](../notebook/assignments_1_and_2.ipynb) so we could always go back to the original files.

| File | What it contains |
| --- | --- |
| [transaction_data.csv](transaction_data.csv) | 728,463 transactions with nine columns |
| [meta_data.csv](meta_data.csv) | The name and description of each of the nine columns |

## Comparing the transaction data with the metadata

The first thing we checked in Assignment 1 was whether the column names in the two files matched. We changed three names in our DataFrame.

| Original column name | Name in the metadata |
| --- | --- |
| `sku_numb3r` | `sku_number` |
| `Manufacturing Site` | `manufacturing_site` |
| `Order-Quantity` | `order_quantity` |

Each row represents a transaction. The same SKU can appear several times on the same day. Since the file does not have a separate transaction ID, we kept the 44 repeated rows we found in Assignment 1. We could not tell whether someone had entered the same order twice or placed two separate orders for the same quantity.

## Information we used for the safety stock calculation

We used the inventory and stocking types to identify finished goods made to stock. We then grouped the orders by the eight-character SKU number. Keeping the SKU number as text preserves the leading zero in values such as `084B19C4`.

Order quantity is in units and lead time is in days. We used the unit price in US dollars to calculate sales in Assignment 1. The safety stock estimates in Assignment 2 are in units.
