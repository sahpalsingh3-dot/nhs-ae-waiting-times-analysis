# NHS A&E Waiting Times Analysis
## Tools: Excel (Power Query) | SQL | Power BI

### Project Overview
Analysis of NHS England A&E waiting times data across 5 months
(April, May, June, September 2024 and January 2025) covering
200+ NHS trusts and urgent care providers across England.

### Data Quality Issue Found and Fixed
- **Problem:** each raw monthly CSV includes a total row alongside the individual provider rows. Summing the files as they are would double-count attendances.
- **Fix:** filtered out rows where the Period column contains "Total" in Power Query, before building the PivotTables and dashboard.
- **Check:** row count went from 991 to 986, which is one total row removed for each of the 5 files.
- **Safeguard:** the folder query only loads files whose names start with `Monthly-AE`, so stray exports are left out of the totals.

### Key Findings
- National 4-hour performance ranged from **73.0%** (January 2025) to **74.6%** (June 2024) — consistently below the NHS 95% target throughout the period
- 12-hour trolley waits spiked in **January 2025** to **61,529**, about **52% above the average of the other four months**
- **142 providers** fell below the 95% 4-hour performance target
- The worst-performing trust was **The Shrewsbury and Telford Hospital NHS Trust**, with a 4-hour performance of just **50.89%**
- Total attendances across the 5-month period: **11.4 million**, of which **61.3%** were Type 1 (major A&E) attendances

### Skills Demonstrated
- Data cleaning and transformation with Excel Power Query (combining files from a folder, removing TOTAL rows, custom calculated columns)
- SQL: aggregations, window functions (RANK, LAG), CTEs
- Power BI: DAX measures, custom sort tables, conditional formatting, Top N filtering
- Presenting findings clearly in a two-page Power BI dashboard

### Files
- [SQL queries](NHS_AE_Queries.sql): monthly performance, trust ranking, 12-hour waits trend, admission rate and attendance type
- [Excel PivotTables summary](Excel_PivotTables_Summary.png)
  
### Dashboard Preview
![NHS A&E Dashboard - Overview](NHS_AE_Page1_Overview.png)

![NHS A&E Dashboard - Trust Performance](NHS_AE_Page2_Trusts.png)

### Data Source
NHS England A&E Waiting Times and Activity Statistics
https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/
