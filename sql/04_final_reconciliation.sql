-- Read-only final reconciliation; run after the documented database load.
USE canadian_labour_market;
SELECT d.`Year`, COUNT(*) AS fact_rows,
       COUNT(DISTINCT f.DateKey) AS months_covered,
       SUM(f.EmploymentValueThousands IS NULL) AS missing_values,
       COUNT(*) - COUNT(DISTINCT f.DateKey, f.ProvinceKey, f.IndustryKey) AS duplicate_rows,
       ROUND(100 * COUNT(f.EmploymentValueThousands) / COUNT(*), 2) AS completeness_pct
FROM fact_employment f JOIN dim_date d ON f.DateKey = d.DateKey
GROUP BY d.`Year` ORDER BY d.`Year`;

SELECT d.YearMonth, p.ProvinceName, i.IndustryLabel, f.StatusFlag
FROM fact_employment f JOIN dim_date d ON f.DateKey=d.DateKey
JOIN dim_province p ON f.ProvinceKey=p.ProvinceKey
JOIN dim_industry i ON f.IndustryKey=i.IndustryKey
WHERE f.EmploymentValueThousands IS NULL ORDER BY d.ReferenceMonth;

WITH monthly AS (
 SELECT ReferenceMonth, SUM(EmploymentValueThousands) AS employment
 FROM vw_employment_analytical GROUP BY ReferenceMonth
), metrics AS (
 SELECT ReferenceMonth, employment,
 LAG(employment, 1) OVER (ORDER BY ReferenceMonth) AS prev_month,
 LAG(employment, 12) OVER (ORDER BY ReferenceMonth) AS prev_year,
 AVG(employment) OVER (ORDER BY ReferenceMonth ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS rolling_avg,
 COUNT(*) OVER (ORDER BY ReferenceMonth ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS window_months
 FROM monthly
)
SELECT m.ReferenceMonth, m.employment,
 ROUND(100 * (m.employment-m.prev_month)/NULLIF(m.prev_month,0),2) AS mom_pct,
 ROUND(100 * (m.employment-m.prev_year)/NULLIF(m.prev_year,0),2) AS yoy_pct,
 ROUND(100 * m.employment/NULLIF(b.employment,0),1) AS recovery_index_pct,
 CASE WHEN m.window_months=12 THEN ROUND(m.rolling_avg,2) END AS rolling_avg_12m
FROM metrics m CROSS JOIN monthly b
WHERE b.ReferenceMonth='2020-02-01'
AND m.ReferenceMonth IN ('2020-02-01','2020-04-01','2025-12-01')
ORDER BY m.ReferenceMonth;

WITH industry_month AS (
 SELECT IndustryKey, IndustryLabel, ReferenceMonth, SUM(EmploymentValueThousands) AS employment
 FROM vw_employment_analytical
 WHERE ReferenceMonth IN ('2020-02-01','2025-12-01')
 GROUP BY IndustryKey, IndustryLabel, ReferenceMonth
)
SELECT c.IndustryLabel, c.employment,
 ROUND(100*c.employment/NULLIF(b.employment,0),1) AS recovery_index_pct
FROM industry_month c JOIN industry_month b ON c.IndustryKey=b.IndustryKey
WHERE c.ReferenceMonth='2025-12-01' AND b.ReferenceMonth='2020-02-01'
ORDER BY c.employment DESC, c.IndustryKey LIMIT 5;

SELECT ReferenceMonth, SUM(EmploymentValueThousands) AS ontario_manufacturing
FROM vw_employment_analytical
WHERE ProvinceCode='ON' AND NAICSCode='31-33'
AND ReferenceMonth IN ('2020-02-01','2024-12-01','2025-11-01','2025-12-01')
GROUP BY ReferenceMonth ORDER BY ReferenceMonth;
