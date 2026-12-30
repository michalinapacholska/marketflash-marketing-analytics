-- Independent campaign-level analytics for the 1,000-row marketing dataset.
-- Source rows are loaded from the authorized original workbook by Python.
-- Missing views are not imputed. CTR and conversion-to-click ratios use matched valid rows.
CREATE TEMP VIEW campaign_quality AS
SELECT *,
  CASE WHEN views > 0 AND clicks BETWEEN 0 AND views THEN 1 ELSE 0 END AS valid_ctr,
  CASE WHEN clicks > 0 AND conversions BETWEEN 0 AND clicks THEN 1 ELSE 0 END AS valid_conversion_ratio
FROM campaign_data;

CREATE TEMP VIEW campaign_by_channel_objective AS
SELECT channel, objective,
       COUNT(*) AS campaigns,
       SUM(expense) AS spend,
       SUM(clicks) AS clicks,
       SUM(engagement) AS engagement_events,
       SUM(conversions) AS reported_conversions,
       SUM(views) AS observed_views,
       COUNT(views) AS views_observed_campaigns,
       SUM(valid_ctr) AS valid_ctr_campaigns,
       SUM(valid_conversion_ratio) AS valid_conversion_ratio_campaigns,
       1.0*SUM(expense)/NULLIF(SUM(conversions),0) AS cost_per_reported_conversion,
       1.0*SUM(expense)/NULLIF(SUM(clicks),0) AS cost_per_click,
       1.0*SUM(CASE WHEN valid_ctr=1 THEN clicks END) /
           NULLIF(SUM(CASE WHEN valid_ctr=1 THEN views END),0) AS observed_ctr,
       1.0*SUM(CASE WHEN valid_conversion_ratio=1 THEN conversions END) /
           NULLIF(SUM(CASE WHEN valid_conversion_ratio=1 THEN clicks END),0) AS matched_conversion_to_click_ratio,
       CASE WHEN objective='Sales' THEN SUM(total_sales) END AS sales_revenue,
       CASE WHEN objective='Sales' AND COUNT(total_sales)=COUNT(*) THEN
           1.0*SUM(total_sales)/NULLIF(SUM(expense),0) END AS roas
FROM campaign_quality
GROUP BY channel, objective;
