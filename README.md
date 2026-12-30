# MarketFlash | Marketing Analytics & Relational Database Design

**Masterschool Data Analytics project (March 2025) • Portfolio reproducibility and quality review (December 2026)**

## Overview

MarketFlash is an educational case study for a marketing agency. The project demonstrates two complementary skills: designing a relational database for campaign management and translating campaign data into interpretable marketing performance insights.

[Explore the original interactive Tableau dashboard (v2)](https://public.tableau.com/app/profile/michalina.pacholska/viz/MarketFlashDashboardv2/Dashboard2).

| Scope | Verified size |
|---|---:|
| Original database design | 9 entities + 2 junction tables |
| Original foreign-key declarations | 12 |
| Original database demonstration | 55 example records across 11 tables |
| Original SQL notebook | 10 analytical and validation queries |
| Separate marketing analysis dataset | 1,000 unique campaigns |
| Marketing channels | 5 |

The 55-record database demonstration and the 1,000-campaign analytical workbook are separate datasets. The latter was not loaded into the original relational demonstration database.

## Original client brief

The Masterschool assignment simulated a growing marketing agency transitioning from a single spreadsheet to a relational database and a self-service dashboard. The brief described 1,000 campaigns for 78 clients in 2023 (the client count is stated in the brief, not independently verified in this portfolio update). The intended audience was a non-technical business owner and marketing team.

The four-day case required structured stakeholder discovery, a database design based on business rules, implementation and testing in SQL, data cleaning, dashboard iteration, and a concise client-facing presentation. Requirements included separating campaign, client, employee, platform, influencer, content, payment, metric and advertisement records, and representing campaign-platform and campaign-influencer many-to-many relationships.

| Client requirement | Evidence retained in the portfolio |
|---|---|
| Translate business requirements into a conceptual and physical data model | Original ER diagram and adapted runnable schema |
| Implement keys, relationships and sample records | 11-table database; five synthetic demonstration records per table |
| Verify the database and investigate performance | Ten adapted SQL examples, integrity and foreign-key checks |
| Support campaign performance decisions | Original Tableau dashboard, cost-per-click and cost-per-reported-conversion analysis by channel and objective |
| Present recommendations to a non-technical stakeholder | Executive insights and links to the original public dashboard |

Audience segment performance was an additional challenge in the brief. The audited analysis here compares channel and campaign objective, not demographic audience segments; it does not claim that the optional audience challenge was reproduced. The brief also required a short presentation, which the author reports submitting as a recording; the private recording and original course materials are not redistributed. The client-interview workflow is a case requirement, not evidence of real commercial consulting.

## Part 1 — Relational database design

The model centers on campaigns and connects clients, employees, campaign metrics, platforms, advertisements, contents, payments and influencers. Two bridge tables capture many-to-many campaign relationships with platforms and influencers.

![Original conceptual ER diagram](visualizations/original_erd.png)

The original 2025 database passed SQLite's integrity and foreign-key checks. The physical schema in this repository is adapted from that database; two composite primary keys were added to prevent duplicate bridge-table relationships. The original model had nine tables with primary keys and twelve declared foreign keys. The diagram is historical, not a byte-for-byte representation of the adapted schema (e.g. the original diagram uses Payment_Date, while the actual database uses Date).

Ten SQL examples demonstrate joins, referential integrity checks, grouping and aggregation, duplicate detection, budget filters, and budget-based cost ratios. Budget-based demo ratios are not actual campaign cost metrics.

The schema does not enforce every cardinality in the original brief: mandatory child rows (e.g. at least one platform per campaign), unique assignment of one metrics record per campaign, and universal supervisor assignment are not fully enforced. These are identified as design limitations rather than claimed as implemented constraints.

For privacy, the included runnable demo uses 55 **new synthetic example records**, not the original contact information or payment details.

## Part 2 — Campaign performance analytics

The campaign dataset contains five channels (Email, Facebook, Instagram, TikTok and YouTube) and two campaign objectives. The underlying data are an educational case, not verified live advertising results.

| Metric | Sales campaigns | Sign-up campaigns |
|---|---:|---:|
| Campaign count | 704 | 296 |
| Reported expense | $17,423,421.54 | $7,469,765.92 |
| Reported conversions | 359,460 | 150,418 |
| Cost per reported conversion | $48.47 | $49.66 |
| Reported sales revenue | $36,469,702.76 | Not observed |
| ROAS (revenue / campaign expense) | 2.09× | Not applicable |

The source uses dollar-formatted expenses and sales values. No profit, margin or causal return is inferred.

![Channel performance](visualizations/channel_performance.png)

### Descriptive insights

- TikTok had the lowest cost per reported conversion among sales campaigns ($45.67); Email had the lowest among sign-up campaigns ($44.24).
- Email had the highest observed sales ROAS (2.27×) among the five channels.
- The objectives have different outcomes; a reported conversion is not assumed to be the same business outcome across sales and sign-up campaigns.

These comparisons are descriptive and do not control for selection, targeting, ad placement, attribution or campaign timing. Randomized testing or appropriate causal designs would be required to estimate incremental channel effects.

## Data quality and methodology

![Funnel data quality](visualizations/funnel_data_quality.png)

The original notebook filled 184 missing view counts with the maximum of engagement, clicks and conversions for the row. This makes the denominator partly derived from the outcomes being analyzed. In the audited update, view counts are left missing instead.

- **184 campaigns (18.4%)** have missing views.
- **18 campaigns** have reported clicks above observed views. Under a matched-funnel ratio definition, those rows cannot be treated as valid CTR observations.
- **71 campaigns** have reported conversions greater than clicks. This may indicate inconsistent measurement definitions, attribution, repeated events, or source quality issues. It is not evidence that the underlying events are impossible.
- **798 campaigns** qualify for a matched click-to-view ratio and **929** qualify for a matched conversion-to-click ratio.
- All **296 missing sales values** belong to sign-up campaigns. These are treated as not observed rather than zero.
- Aggregate cost metrics use total spend divided by the total reported outcome count. Matched funnel ratios use a ratio of sums over valid paired rows, not an unweighted mean of row percentages. ROAS is calculated from sales campaigns only.

Engagement is an event count, not the number of unique engaged individuals. Counts can represent different attribution windows, and this analysis does not measure individual psychological responses or verify conversion attribution.

## Reproduce the project

Python 3.10+, pandas, openpyxl, matplotlib, and SQLite (included with Python) are sufficient.

```bash
pip install -r requirements.txt
python analysis/run_demo.py
```

The demo rebuilds the relational schema, loads privacy-safe synthetic data, executes the ten SQL query views, and verifies integrity, table counts and foreign keys.

To rerun the campaign analysis, use an authorized copy of the **original, un-imputed** marketing workbook:

```bash
python analysis/run_analysis.py --input /path/to/marketflash_marketing_data_2023.xlsx
python analysis/make_figures.py
```

The notebook [marketflash_analysis.ipynb](notebooks/marketflash_analysis.ipynb) provides a guided demo and aggregate analysis preview.

Only aggregate analytics results are distributed. Source spreadsheets, personal contact fields, the original database binary, private source URLs and notebook outputs are intentionally excluded.

## Repository structure

| Path | Purpose |
|---|---|
| `sql/01_schema.sql` | Adapted relational schema |
| `sql/02_demo_seed.sql` | Synthetic demo fixtures |
| `sql/03_demo_queries.sql` | Ten SQL query views adapted from the original notebook |
| `sql/04_campaign_kpis.sql` | Audited campaign-level KPI calculations |
| `analysis/` | Python runners and chart generation |
| `notebooks/` | Guided Jupyter notebook |
| `results/` | Audited aggregate output and data quality statistics |
| `visualizations/` | Historical ER diagram and audited charts |

## Further improvements

- Clarify campaign attribution windows and metric semantics before treating reported metrics as a sequential funnel.
- Remove redundant client references from advertisements or enforce consistency with the linked campaign.
- Add constraints for nonnegative financial/metric fields and a uniqueness rule for campaign metrics if the business requires one-to-one assignment.
- Separate transaction and event-level data for more robust customer-level behavioral analytics.
- Test incrementality with a pre-specified experiment, rather than selecting channels solely from descriptive ratios.

## Author

Michalina Pacholska — Data Analyst with an academic background in Business Psychology.

Original 2025 Masterschool project developed with SQLite, Beekeeper Studio, Python and Tableau; quality audit, reproducibility adaptations, and portfolio packaging completed with AI assistance in December 2026.
