-- Original 2025 SQLite schema, adapted for a reproducible demo.
-- Composite primary keys added to the two bridge tables.
PRAGMA foreign_keys=ON;

CREATE TABLE Clients(
	Client_ID VARCHAR(255) PRIMARY KEY,
  Client_Name VARCHAR(255) NOT NULL,
  Contact_Details VARCHAR(255) NOT NULL,
  Industry VARCHAR(255),
  Contract_Start_Date DATE,
	Contract_End_Date DATE
      );

CREATE TABLE Employees(
	Employee_ID VARCHAR(255) PRIMARY KEY,
  Employee_Name VARCHAR(255) NOT NULL,
  Role VARCHAR(255),
  Contact_Info VARCHAR(255) NOT NULL,
  Department VARCHAR(255),
  Employee_Since DATE,
  Manager_ID VARCHAR(255),
  FOREIGN KEY(Manager_ID) REFERENCES Employees(Employee_ID)
    );

CREATE TABLE Metrics(
	Metric_ID VARCHAR(255) PRIMARY KEY,
  Impressions INT,
  Clicks INT,
  Engagement INT,
  Conversion_Rate INT
    );

CREATE TABLE Platforms(
	Platform_ID VARCHAR(255) PRIMARY KEY,
  Platform_Name VARCHAR(255) NOT NULL,
  URL TEXT NOT NULL,
  Contact_Person VARCHAR(255),
  Contact_Phone VARCHAR(255) ,
	Contact_Email VARCHAR(255) 
      );

CREATE TABLE Influencers(
	Influencer_ID VARCHAR(255) PRIMARY KEY,
  Influencer_Name VARCHAR(255) NOT NULL,
  Social_Handle VARCHAR(255),
  Follower_Count NUMERIC,
  Contact_Details VARCHAR(255) NOT NULL
	       );

CREATE TABLE Campaigns(
	Campaign_ID VARCHAR(255) PRIMARY KEY,
  Campaign_Name VARCHAR(255) NOT NULL,
  Start_Date DATE NOT NULL,
  End_Date DATE,
  Budget NUMERIC NOT NULL,
  Client_ID VARCHAR(255) NOT NULL,
  Employee_ID VARCHAR(255) NOT NULL,
  Metric_ID VARCHAR(255) NOT NULL,
  FOREIGN KEY(Client_ID) REFERENCES Clients(Client_ID),
  FOREIGN KEY(Employee_ID) REFERENCES Employees(Employee_ID),
	FOREIGN KEY(Metric_ID) REFERENCES Metrics(Metric_ID)
  );

CREATE TABLE Advertisements(
	Ad_ID VARCHAR(255) PRIMARY KEY,
  Ad_Name VARCHAR(255) NOT NULL,
  Type VARCHAR(255),
  Duration VARCHAR(255),
  Budget NUMERIC NOT NULL,
  Client_ID VARCHAR(255),
  Campaign_ID VARCHAR(255) NOT NULL,
  Platform_ID VARCHAR(255) NOT NULL,
  FOREIGN KEY(Campaign_ID) REFERENCES Campaigns(Campaign_ID),
  FOREIGN KEY(Platform_ID) REFERENCES Platforms(Platform_ID)
  );

CREATE TABLE Contents(
	Content_ID VARCHAR(255) PRIMARY KEY,
  Title VARCHAR(255) NOT NULL,
  Description TEXT,
  Media_Type VARCHAR(255),
  Creation_Date DATE,
  Campaign_ID VARCHAR(255) NOT NULL,
  FOREIGN KEY(Campaign_ID) REFERENCES Campaigns(Campaign_ID)
    );

CREATE TABLE Payments(
	Payment_ID VARCHAR(255) PRIMARY KEY,
  Date DATE,
  Amount NUMERIC,
  Payment_Type VARCHAR(255),
  Payment_Details VARCHAR(255),
  Campaign_ID VARCHAR(255) NOT NULL,
  FOREIGN KEY(Campaign_ID) REFERENCES Campaigns(Campaign_ID)
    );

CREATE TABLE Influencer_Campaigns(
	  Influencer_ID VARCHAR(255) NOT NULL,
  Campaign_ID VARCHAR(255) NOT NULL,
  FOREIGN KEY(Influencer_ID) REFERENCES Influencers(Influencer_ID),
  FOREIGN KEY(Campaign_ID) REFERENCES Campaigns(Campaign_ID),
  PRIMARY KEY (Influencer_ID, Campaign_ID)
);

CREATE TABLE Platform_Campaigns(
	  Platform_ID VARCHAR(255) NOT NULL,
  Campaign_ID VARCHAR(255) NOT NULL,
  FOREIGN KEY(Platform_ID) REFERENCES Platforms(Platform_ID),
  FOREIGN KEY(Campaign_ID) REFERENCES Campaigns(Campaign_ID),
  PRIMARY KEY (Platform_ID, Campaign_ID)
);

