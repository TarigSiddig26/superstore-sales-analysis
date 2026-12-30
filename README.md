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
2. **Built KPIs** (10 in total: Total Sales, Total Profit, Profit Margin, Order Count, Customer Count, Average Order Value, Average Discount, Total Quantity, Average Items per Order, Average Profit per Order).

Analyzed profit by discount level.
Analyzed profit by sub-category.

## Key results

| KPI | Value |
| --- | --- |
| Total Sales | 2,296,919.49 |
| Total Profit | 286,409.08 |
| Profit Margin | 12.47% |
| Order Count | 5,009 |
| Customer Count | 793 |
| Average Order Value | 458.56 |
| Average Discount | 15.62% |
| Total Quantity | 37,871 |
| Average Items per Order | 7.56 |
| Average Profit per Order | 57.18 |


## Discount vs profit

I grouped all rows by discount level and summed sales and profit for each level.

- Profit is positive from 0% to 20% discount. From 30% and up, every discount level loses money, with no exception.
- Orders with no discount make 320,988 profit, more than the company total of 286,409. They pay for all the losses from discounted orders.
- Discounts of 30% and more destroy 135,364 of profit in total.
- At 70% discount the loss is about 99% of sales. At 80% it is 180%.

![Profit by Discount](profit-by-discount.png)

## Sub-category analysis

I summed profit by sub-category and sorted from smallest to biggest. Three sub-categories lose money:

- Tables: -17,725 (the worst by far)
- Bookcases: -3,473
- Supplies: -1,189

The other 14 sub-categories are all profitable. Machines is positive on the full data (+3,385), so the big March 2014 loss was driven by the 50% discount, not by the product itself.


## Finding: why 2015 sales were lower than 2014

- Total sales fell from 483,966 (2014) to 470,533 (2015). 2015 was the only year that fell.
- Most of the drop came from the South region: 103,846 in 2014 to 71,360 in 2015.
- Within South, Q1 2014 was unusually high (44,262 vs 16,444 in Q1 2015).
- Breaking Q1 down by month, March 2014 was the peak (32,911), driven by Technology, sub-category Machines.
- All of March's Machines sales in South came from one order in Florida worth 23,459.78.
- Conclusion: the 2015 drop was not a real decline. It came from one unusually large order in 2014.

## Seasonality

Q4 is the highest sales quarter in every year of the data (for example 280,054 in 2017).



## SQL Analysis (MariaDB)

I loaded the same dataset into MariaDB and analyzed it with SQL ([superstore_queries.sql](superstore_queries.sql)). The SQL table keeps all 9,994 rows (1 duplicate was removed in the Excel work), so totals differ slightly.

- West has the highest profit margin (14.94%) and Central the lowest (7.92%).
- Three sub-categories lose money: Tables, Bookcases and Supplies.
- Tables are profitable with no discount, but lose money at every discount level from 20% up.

## Next steps

Analyze profit by customer segment.

## Author   

Tarig Siddig | Computer Science graduate, aspiring data analyst
