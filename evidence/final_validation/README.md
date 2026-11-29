# Final application validation — 29 November 2026

**Release:** [PBIX upload 3609ea4](https://github.com/Ethannguye/BSMM8730-canadian-labour-market-analytics/commit/3609ea423a1f259ee24e5e359daf9ad129c521bd). The PBIX blob is `e997a5baa69b129fdd13b594c4fa7044a326c40b` (1,739,885 bytes). The file was uploaded at 00:31 Windsor time on 29 November.

## Evidence and scope

Independent calculations were performed on all 17,640 rows of the committed [full fact CSV](../../data/prepared/full/fact_employment.csv) (blob fe012f33293b85e3af974b2fa3f24893a9dfaccb), using the industry classification and the exclusion rule in [SQL schema](../../sql/01_schema.sql). Results were compared with the team's Power BI Online screenshots from 28–29 November and the [documented local MySQL results](../../sql/README.md). This is not a new live MySQL execution, PBIX binary inspection, or independent Power BI refresh.

## Data quality

| Metric | Recalculated CSV | Power BI screenshot | Documented MySQL |
|---|---:|---:|---:|
| Fact rows | 17,640 | 17,640 | 17,640 |
| Distinct reference months | 84 | 84 | 84 |
| Distinct month/province/industry keys | 17,640 | — | 17,640 |
| Excess duplicate rows | 0 | 0 | 0 |
| Blank employment values | 9 | 9 | 9 |
| Nonblank employment rate | 99.95% | 99.95% | Derived from documented counts |
| Analytical rows | 14,280 | Not shown | 14,280 |

All seven years contain 2,520 records and 12 months. Full source grid: 84 months × 10 provinces × 21 source industry labels. The reporting rule excludes three aggregate labels and the combined Wholesale and retail trade category, leaving 17 non-overlapping industries. Do not sum employment over months or combine overlapping series.

All nine missing values are Prince Edward Island, Utilities [22], with source status flag `x`: 2019-12, 2020-03, 2020-04, 2022-06, 2022-09, 2025-05, 2025-06, 2025-08 and 2025-09. Keep the rows and NULL values; the flag is preserved rather than imputing zero. This audit does not establish the reason behind the source flag independently. Completeness is measurement availability, not proof of accuracy.

## Calculation reconciliation

| Metric | Recalculated from CSV | Screenshot |
|---|---:|---:|
| January 2019 employment (thousands) | 18,921.1 | 18,921 |
| February 2020 employment | 19,203.0 | 19,203.0 |
| April 2020 employment | 16,085.6 | 16,086 |
| December 2024 employment | 20,935.2 | 20,935 |
| November 2025 employment | 21,136.7 | 21,137 |
| December 2025 employment | 21,146.1 | 21,146.1 |
| December 2025 YoY | 1.01% | 1.01% |
| December 2025 MoM | 0.04% | 0.04% |
| December 2025 recovery | 110.1% | 110.1% |
| December 2025 trailing 12-month average | 21,022.375 | 21,022.38 |
| Ontario manufacturing, December 2025 | 831.0 | 831 |
| Ontario manufacturing, December 2025 YoY | 1.18% | 1.18% |
| Ontario manufacturing, December 2025 MoM | 0.83% | 0.83% |
| Ontario manufacturing recovery | 107.9% | 107.9% |

Formulas: YoY = (current − same month prior year) / prior year; MoM = (current − previous month) / previous month; recovery = current / February 2020; trailing average = arithmetic mean of monthly employment totals for the last 12 months. Return blank for unavailable or zero comparison denominators. Screenshots show two rolling-average measures with different apparent start-of-series behavior; the full-window December 2025 result reconciles, but early-month policy must be checked across pages before sign-off.

## Top five, December 2025

| Industry | Employment (thousands) | Recovery |
|---|---:|---:|
| Health care and social assistance | 2,957.9 | 117.4% |
| Retail trade | 2,257.5 | 97.4% |
| Professional, scientific and technical services | 1,998.0 | 127.6% |
| Manufacturing | 1,851.6 | 105.5% |
| Construction | 1,630.9 | 108.5% |

The five industries are ranked by employment, not recovery. Retail remains 2.6% below baseline; four exceed it.

## Functional evidence from the team session

| Test | Observed result | Status |
|---|---|---|
| Ontario/manufacturing in Industry Deep Dive and Labour Market Overview | Cards and charts updated; values above reconcile | Observed pass |
| Drill-through to recovery and Back | Team exercised navigation | Team-reported pass |
| Monthly YoY visual | Removed residual March/Q1 filters; month-level trend displayed | Observed pass |
| Industry slicer | Removed residual manufacturing restriction; team confirmed correction | Team-reported pass |
| Executive Overview February 2020 | Employment 19,203.0; recovery 100%; historical chart retained; negative MoM red | Observed pass |
| Industry Size & Recovery February 2020 | Same five industries in both charts; each recovery 100%, gray bars | Observed pass |
| Data Validation | Annual rows, 12 months/year, nine missing records, zero duplicates | Observed pass |
| Power BI Service | Owner opened and edited report on macOS | Observed pass |
| Instructor access | Confirmed by the team on 29 November 2026 | Team-confirmed pass |
| Submitted PBIX operation | Confirmed by the team on 29 November 2026; refresh not independently retested | Team-confirmed pass (operation) |
| Fresh MySQL execution | Historical local results documented; no fresh connection in this audit | Pending |

## Reproduction

Run the existing [SQL checks](../../sql/02_validation.sql) on the populated MySQL database; follow the [database guide](../../docs/D4_3_database_access.md) for a fresh instance. Use [the reconciliation query](../../sql/04_final_reconciliation.sql) for selected-month and baseline checks. Record actual output, not just expected values. The PBIX can be downloaded from [powerbi/](../../powerbi/). Confirm all slicers and early rolling-average behavior after any new build; recheck reader access after replacement. The team's confirmation of instructor access and PBIX operation is recorded above and does not imply an independent fresh refresh or database rebuild. The online URL and credentials should be shared with the instructor through authorized channels rather than posted publicly.
