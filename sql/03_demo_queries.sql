-- Adapted from ten original 2025 notebook queries.
-- Demo campaign budgets are not actual marketing expenses.

-- advertisements
CREATE VIEW demo_advertisements AS
SELECT * FROM Advertisements;

-- orphan_campaigns
CREATE VIEW demo_orphan_campaigns AS
SELECT c.Campaign_ID, c.Client_ID
FROM Campaigns c
LEFT JOIN Clients cl ON c.Client_ID = cl.Client_ID
WHERE cl.Client_ID IS NULL;

-- campaign_performance
CREATE VIEW demo_campaign_performance AS
SELECT c.Campaign_Name, m.Impressions, m.Clicks, m.Engagement
FROM Campaigns c
JOIN Metrics m ON c.Metric_ID = m.Metric_ID;

-- campaign_clients
CREATE VIEW demo_campaign_clients AS
SELECT c.Campaign_ID, c.Campaign_Name, cl.Client_Name
FROM Campaigns c
JOIN Clients cl ON c.Client_ID = cl.Client_ID;

-- employees_without_manager
CREATE VIEW demo_employees_without_manager AS
SELECT Employee_ID, Employee_Name
FROM Employees
WHERE Manager_ID IS NULL;

-- campaigns_per_client
CREATE VIEW demo_campaigns_per_client AS
SELECT cl.Client_Name, COUNT(c.Campaign_ID) AS Total_Campaigns
FROM Clients cl
LEFT JOIN Campaigns c ON cl.Client_ID = c.Client_ID
GROUP BY cl.Client_Name;

-- duplicate_campaign_names
CREATE VIEW demo_duplicate_campaign_names AS
SELECT Campaign_Name, COUNT(*)
FROM Campaigns
GROUP BY Campaign_Name
HAVING COUNT(*) > 1;

-- high_budget_campaigns
CREATE VIEW demo_high_budget_campaigns AS
SELECT Campaign_ID, Campaign_Name, Budget
FROM Campaigns
WHERE Budget > 20000;

-- budget_per_click
CREATE VIEW demo_budget_per_click AS
SELECT
    c.Campaign_ID,
    c.Campaign_Name,
    1.0 * c.Budget / m.Clicks AS Budget_Per_Click
FROM Campaigns c
JOIN Metrics m ON c.Metric_ID = m.Metric_ID
WHERE m.Clicks > 0;

-- budget_per_estimated_conversion
CREATE VIEW demo_budget_per_estimated_conversion AS
SELECT
    c.Campaign_ID,
    c.Campaign_Name,
    c.Budget / (m.Clicks * (m.Conversion_Rate / 100.0)) AS Budget_Per_Estimated_Conversion
FROM Campaigns c
JOIN Metrics m ON c.Metric_ID = m.Metric_ID
WHERE m.Clicks > 0 AND m.Conversion_Rate > 0;
