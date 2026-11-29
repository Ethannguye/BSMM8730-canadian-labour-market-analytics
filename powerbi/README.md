# Power BI report

The current application file is [Group3_PowerBI_Updated.pbix](Group3_PowerBI_Updated.pbix), updated on **November 29, 2026**. It contains **seven report pages**, shown in the final screenshot gallery below. The recommended starting page is **Executive Overview.** (including the final period in the tab name).

## Open the report

1. Download the PBIX file using the link above. GitHub stores the file; it does not run the interactive report in its file preview.
2. Open the downloaded file in Power BI Desktop on Windows.
3. Start with **Executive Overview.**. For the national overview, select **Reference Month = 2025-12**, **Province = All** and **Industry = All**. Other pages may use the Ontario/manufacturing example.
4. Open **Industry Size & Recovery** for the five largest industries, or use the other pages for detailed analysis.
5. To reconnect, refresh or rebuild the underlying MySQL database, follow the [database access and load instructions](../docs/D4_3_database_access.md).

The team uploaded and edited the report in Power BI Service on macOS and confirms that the submitted PBIX works and the instructor can access the hosted report (29 November 2026). See the [D.4.3 task tracker](https://github.com/Ethannguye/BSMM8730-canadian-labour-market-analytics/issues/3) for the access status.

## Report pages

| Page | Purpose |
|---|---|
| Data Validation | Record counts, month coverage, missing values, duplicate checks, annual completeness and monthly calculation checks |
| Labour Market Overview | Latest-month employment, YoY, MoM and recovery KPIs; monthly trend and YoY charts |
| Industry Deep Dive | Selected industry and province KPIs, rolling average, monthly YoY and province comparison |
| Province Industry Matrix | Province-by-industry comparison and drill-through entry |
| Employment Recovery | Employment trends relative to the February 2020 baseline |
| Executive Overview. | Selected-month KPIs, historical trend, rolling average and provincial comparison |
| Industry Size & Recovery | Employment and recovery of the five largest industries in the selected context |

## Final validation

See the [29 November validation record](../evidence/final_validation/README.md) and [reconciliation SQL](../sql/04_final_reconciliation.sql). Retest the report and reader access after any future replacement or refresh.

## Completed dashboard pages

### Executive Overview — December 2025

![Executive Overview — December 2025](../evidence/powerbi_final/09_Executive_Overview_Final_Dashboard.png)

### Labour Market Overview — monthly employment and YoY trends

![Labour Market Overview — monthly employment and YoY trends](../evidence/powerbi_final/08_Labour_Market_Overview_Final_Dashboard.png)

### Industry Deep Dive — manufacturing

![Industry Deep Dive — manufacturing](../evidence/powerbi_final/07_Industry_Deep_Dive_Final_Dashboard.png)

### Province Industry Matrix — employment and YoY comparison

![Province Industry Matrix — employment and YoY comparison](../evidence/powerbi_final/03_Employment_Matrix_KPI_Cards.png)

### Employment Recovery — Ontario manufacturing

![Employment Recovery — Ontario manufacturing](../evidence/powerbi_final/06_Employment_Recovery_Final_Dashboard.png)

### Industry Size & Recovery — December 2025

![Industry Size & Recovery — December 2025](../evidence/powerbi_final/10_Industry_Size_Recovery_Final_Dashboard.png)

### Data Quality & Validation — 17,640 records and 99.95% completeness

![Data Quality & Validation — 17,640 records and 99.95% completeness](../evidence/powerbi_final/11_Data_Validation_Final_Dashboard.png)

[Full final screenshot gallery](../evidence/powerbi_final/README.md).

## Reading the figures

- Employment levels are measured in **thousands of employed persons**, for a selected reference month.
- YoY and MoM compare the selected month with the same month one year earlier and with the previous month, respectively.
- The recovery index uses **February 2020 = 100%**. An index of 110.1% means employment is approximately 10.1% above that baseline.
- The five industries are selected by **employment size**. Their recovery chart describes those same industries; it does not identify the five highest recovery indices across all industries.
- The historical overview line covers 2019–2025, while the cards and province bars describe the selected month.
- Source: **Statistics Canada, Labour Force Survey**; calculations and report visuals by Group 3. Dataset sources are linked in the [project README](../README.md#source-links).

## Earlier report archive

[Canadian_Labour_Market_Analytics_Group3.pbix..pbix.zip](Canadian_Labour_Market_Analytics_Group3.pbix..pbix.zip) is retained as an earlier archive. Use **Group3_PowerBI_Updated.pbix** for the current seven-page report.
