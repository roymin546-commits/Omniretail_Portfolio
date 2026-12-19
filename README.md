# OmniRetail | End-to-End Retail Sales Analytics

**Portfolio case study by Md. Minhaz Rahim**  
**Analysis period:** January–December 2024

## Project overview

This project analyzes retail sales performance across regions, product categories, stores, customers, payment methods and returns. It demonstrates an end-to-end workflow from raw data assessment and cleaning to PostgreSQL analysis, Power BI reporting, and evidence-based business recommendations.

**Tools:** Python (Pandas) · PostgreSQL · SQL · Power BI · DAX

## Dataset and workflow

- Restructured the original 1,200-row, 6-column input into an analysis-ready table of **500 sales transactions and 12 fields**. This was a structural transformation, not the deletion of 700 transactions.
- Standardized dates, numeric fields and return flags; checked unique transaction IDs, missing values, duplicates and amount consistency.
- Loaded the cleaned dataset into PostgreSQL (`retail.sales`) and used analytical SQL queries to answer **10 business questions**, with `retail.vw_sales_analysis` supporting reporting logic.
- Connected Power BI to the PostgreSQL source, created a calendar relationship and DAX measures, then built and tested three interactive report pages.
- Documented the analytical results, business recommendations and limitations.

## Executive KPI summary

| Metric | Result |
|---|---:|
| Gross revenue | 497,663.79 |
| Sales transactions | 500 |
| Units sold | 2,481 |
| Unique customers | 186 |
| Unique product IDs | 50 |
| Unique store IDs | 10 |
| Average revenue per sale | 995.33 |
| Returned transactions | 50 |
| Transaction return rate | 10.00% |

Monetary amounts are in source-dataset currency units; a currency was not specified.

## Power BI report

1. **Executive Sales Overview** — six KPIs, four dropdown slicers, regional revenue, quarterly revenue trend and gross revenue by product category.
2. **Product & Return Analysis** — category performance, transaction return rates, top five products by units sold and average unit price.
3. **Store, Customer & Payment Analysis** — store-level performance, payment-method revenue and top-spending customers.

The enhanced Executive Overview was tested using the Electronics filter. Its six KPI cards and three charts responded, and clearing the filter restored the unfiltered totals.

## Key findings

| Business question | Finding |
|---|---|
| Leading region | West: 143,823.03 gross revenue (28.90% of total) |
| Leading product category by gross revenue | Clothing: 107,516.24 |
| Highest average revenue per sale | Grocery: 1,064.36 |
| Highest category return rate | Electronics: 15.63%, compared with 10.00% overall |
| Leading product by units sold | P0040: 113 units |
| Store performance | S002 led revenue and transactions; S003 had the lowest revenue |
| Leading payment method by revenue | Credit Card: 129,179.96 |
| Leading quarter | 2024 Q2: 143,221.26 gross revenue |

## Business recommendations

- Investigate return reasons in Electronics before making product or fulfillment changes.
- Examine transaction volumes and basket sizes in the East region and store S003.
- Review availability and replenishment for high-volume products such as P0040.
- Evaluate customer retention using additional purchase and return data.

These are evidence-based priorities for investigation, not confirmed causal explanations.

## Repository files

The following names are the intended portfolio package. Include the files for which publication is authorized.

| File | Purpose |
|---|---|
| D04 - SQL Database and Query Documentation | PostgreSQL database and SQL query documentation |
| D06 - SQL Business Problem Analysis | Business questions, SQL analysis and findings |
| `D07_Omniretail_Final_Analysis_Report (2).docx` | Final analysis report, findings and recommendations |
| `Omniretail_01_Data_Profiling (1).ipynb` | Python data profiling, cleaning and preparation |
| `Omniretail_Cleaned_Sales (1).csv` | Cleaned transactional dataset |
| `Omniretail_Database_Schema.sql` | PostgreSQL database schema |
| `Omniretail_project.pbix` | Interactive Power BI dashboard |
| `Omniretail_project.pdf` | Static preview of the three dashboard pages |
| `omnireail_db.sql` | PostgreSQL database script |
| `omniretail_db_2nd.sql` | Additional PostgreSQL database script |
| `README.md` | Project overview and documentation |

The PBIX uses a local PostgreSQL connection. To refresh it on another machine, recreate or access the appropriate database and update the source connection and credentials locally. The PDF is the portable preview and does not require a database connection.

## Analysis limitations

The dataset contains 500 transactions from one year and has a constant recorded unit price. Store–region and product–category mappings are not unique. No cost, inventory, actual refund or demographic fields are available. The analysis therefore describes gross sales and transaction-level return flags; it does not establish profitability, actual refunds, returned quantities or causal effects.

## Author

**Md. Minhaz Rahim**  
Digital marketing professional transitioning into data analytics.

This project was completed as a learning and portfolio case study. Only share source data and files when permitted; do not publish private data, database credentials or access tokens.
