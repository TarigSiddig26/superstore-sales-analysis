# Sales & Profit Analysis | Excel (Superstore)

An Excel project on a retail sales dataset. I cleaned the data, built KPIs and a PivotTable dashboard, and investigated why 2015 sales were lower than 2014.

## Dataset

- Source: Superstore retail sales dataset from Kaggle (public practice data, not a real client's data).
- Size: 9,994 records originally, 9,993 rows after removing 1 duplicate.
- Period: orders from 03 Jan 2014 to 30 Dec 2017.
- Currency: USD.

## Tools and skills

- Excel: PivotTables, Pivot Charts, Calculated Fields, formulas, data validation
- Data cleaning and quality checks

## What I did

1. **Cleaned the data**
   - Checked every column for blanks with `COUNTBLANK` (0 blanks found).
   - Removed 1 duplicate row.
   - Order Date had 5,951 cells stored as text. I converted them to real dates (day/month/year) with Text to Columns.
   - Checked that Ship Date is never before Order Date.
   - Cleaned text columns (Region, Category, Segment) with `TRIM` and `PROPER`, then checked the unique values.
2. **Built KPIs** (9 in total, including Total Sales, Total Profit, Profit Margin, Order Count, Average Order Value, Average Discount, Total Quantity, Average Items per Order, Average Profit per Order).
3. **Built a dashboard with PivotTables and Pivot Charts**: sales, profit and profit margin by region, and sales by quarter.

## Key results

| KPI | Value |
|---|---|
| Total Sales | 2,296,919 |
| Total Profit | 286,409 |
| Profit Margin | 12.47% |

Profit margin by region (Profit / Sales):

| Region | Margin |
|---|---|
| West | 14.94% |
| East | 13.49% |
| South | 11.93% |
| Central | 7.92% |

- West has the highest sales and profit. Central has the lowest margin.
- Margin is calculated as total Profit divided by total Sales for each region. It is not the sum of row-level ratios, which gives meaningless numbers.
- Some rows have negative profit. These are real loss-making orders, mostly with high discounts (for example 80%). I kept them because they are part of the story, not errors.

![profit margin by region]
(profit-margin-by-region.png)

## Finding: why 2015 sales were lower than 2014

- Total sales fell from 483,966 (2014) to 470,533 (2015). 2015 was the only year that fell.
- Most of the drop came from the South region: 103,846 in 2014 to 71,360 in 2015.
- Within South, Q1 2014 was unusually high (44,262 vs 16,444 in Q1 2015).
- Breaking Q1 down by month, March 2014 was the peak (32,911), driven by Technology, sub-category Machines.
- All of March's Machines sales in South came from one order in Florida worth 23,459.78.
- Conclusion: the 2015 drop was not a real decline. It came from one unusually large order in 2014.

## Seasonality

Q4 is the highest sales quarter in every year of the data (for example 280,054 in 2017).

## Next steps

- Sub-category analysis (which sub-categories lose money).
- Discount vs profit analysis.

## Author

Tarig Siddig | Computer Science graduate, aspiring data analyst
