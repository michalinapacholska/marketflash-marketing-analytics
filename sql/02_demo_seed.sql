-- Synthetic demo records only; not the source of the 1,000-campaign analysis.
PRAGMA foreign_keys=ON;
BEGIN;
INSERT INTO Clients (Client_ID, Client_Name, Contact_Details, Industry) VALUES
  ('CL1', 'Demo Client 1', 'not-distributed', 'Example sector'),
  ('CL2', 'Demo Client 2', 'not-distributed', 'Example sector'),
  ('CL3', 'Demo Client 3', 'not-distributed', 'Example sector'),
  ('CL4', 'Demo Client 4', 'not-distributed', 'Example sector'),
  ('CL5', 'Demo Client 5', 'not-distributed', 'Example sector');

INSERT INTO Employees (Employee_ID, Employee_Name, Role, Contact_Info, Department, Manager_ID) VALUES
  ('E1', 'Demo Employee 1', 'Manager', 'not-distributed', 'Marketing', NULL),
  ('E2', 'Demo Employee 2', 'Analyst', 'not-distributed', 'Marketing', 'E1'),
  ('E3', 'Demo Employee 3', 'Analyst', 'not-distributed', 'Marketing', 'E1'),
  ('E4', 'Demo Employee 4', 'Analyst', 'not-distributed', 'Marketing', 'E1'),
  ('E5', 'Demo Employee 5', 'Analyst', 'not-distributed', 'Marketing', 'E1');

INSERT INTO Metrics (Metric_ID, Impressions, Clicks, Engagement, Conversion_Rate) VALUES
  ('M1', 10000, 500, 750, 5),
  ('M2', 20000, 1000, 1500, 6),
  ('M3', 30000, 1500, 2250, 7),
  ('M4', 40000, 2000, 3000, 8),
  ('M5', 50000, 2500, 3750, 9);

INSERT INTO Platforms (Platform_ID, Platform_Name, URL) VALUES
  ('P1', 'Email', 'https://example.invalid'),
  ('P2', 'Facebook', 'https://example.invalid'),
  ('P3', 'Instagram', 'https://example.invalid'),
  ('P4', 'TikTok', 'https://example.invalid'),
  ('P5', 'YouTube', 'https://example.invalid');

INSERT INTO Influencers (Influencer_ID, Influencer_Name, Social_Handle, Follower_Count, Contact_Details) VALUES
  ('I1', 'Demo Influencer 1', 'demo_handle_1', 10000, 'not-distributed'),
  ('I2', 'Demo Influencer 2', 'demo_handle_2', 20000, 'not-distributed'),
  ('I3', 'Demo Influencer 3', 'demo_handle_3', 30000, 'not-distributed'),
  ('I4', 'Demo Influencer 4', 'demo_handle_4', 40000, 'not-distributed'),
  ('I5', 'Demo Influencer 5', 'demo_handle_5', 50000, 'not-distributed');

INSERT INTO Campaigns (Campaign_ID, Campaign_Name, Start_Date, End_Date, Budget, Client_ID, Employee_ID, Metric_ID) VALUES
  ('C1', 'Demo Campaign 1', '2023-01-01', '2023-01-31', 10000, 'CL1', 'E1', 'M1'),
  ('C2', 'Demo Campaign 2', '2023-01-01', '2023-01-31', 20000, 'CL2', 'E2', 'M2'),
  ('C3', 'Demo Campaign 3', '2023-01-01', '2023-01-31', 30000, 'CL3', 'E3', 'M3'),
  ('C4', 'Demo Campaign 4', '2023-01-01', '2023-01-31', 40000, 'CL4', 'E4', 'M4'),
  ('C5', 'Demo Campaign 5', '2023-01-01', '2023-01-31', 50000, 'CL5', 'E5', 'M5');

INSERT INTO Advertisements (Ad_ID, Ad_Name, Type, Duration, Budget, Client_ID, Campaign_ID, Platform_ID) VALUES
  ('A1', 'Demo Ad 1', 'Digital', '30 days', 1000, 'CL1', 'C1', 'P1'),
  ('A2', 'Demo Ad 2', 'Digital', '30 days', 2000, 'CL2', 'C2', 'P2'),
  ('A3', 'Demo Ad 3', 'Digital', '30 days', 3000, 'CL3', 'C3', 'P3'),
  ('A4', 'Demo Ad 4', 'Digital', '30 days', 4000, 'CL4', 'C4', 'P4'),
  ('A5', 'Demo Ad 5', 'Digital', '30 days', 5000, 'CL5', 'C5', 'P5');

INSERT INTO Contents (Content_ID, Title, Description, Media_Type, Creation_Date, Campaign_ID) VALUES
  ('CT1', 'Demo Content 1', 'Synthetic content', 'Image', '2023-01-01', 'C1'),
  ('CT2', 'Demo Content 2', 'Synthetic content', 'Image', '2023-01-01', 'C2'),
  ('CT3', 'Demo Content 3', 'Synthetic content', 'Image', '2023-01-01', 'C3'),
  ('CT4', 'Demo Content 4', 'Synthetic content', 'Image', '2023-01-01', 'C4'),
  ('CT5', 'Demo Content 5', 'Synthetic content', 'Image', '2023-01-01', 'C5');

INSERT INTO Payments (Payment_ID, Date, Amount, Payment_Type, Payment_Details, Campaign_ID) VALUES
  ('PY1', '2023-01-15', 500, 'Demo', 'not-distributed', 'C1'),
  ('PY2', '2023-01-15', 1000, 'Demo', 'not-distributed', 'C2'),
  ('PY3', '2023-01-15', 1500, 'Demo', 'not-distributed', 'C3'),
  ('PY4', '2023-01-15', 2000, 'Demo', 'not-distributed', 'C4'),
  ('PY5', '2023-01-15', 2500, 'Demo', 'not-distributed', 'C5');

INSERT INTO Influencer_Campaigns (Influencer_ID, Campaign_ID) VALUES
  ('I1', 'C1'),
  ('I2', 'C2'),
  ('I3', 'C3'),
  ('I4', 'C4'),
  ('I5', 'C5');

INSERT INTO Platform_Campaigns (Platform_ID, Campaign_ID) VALUES
  ('P1', 'C1'),
  ('P2', 'C2'),
  ('P3', 'C3'),
  ('P4', 'C4'),
  ('P5', 'C5');

COMMIT;
