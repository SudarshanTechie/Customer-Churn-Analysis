# Customer Churn Analysis using SQL Server and Power BI

## Project Overview
This project focuses on analyzing customer churn, subscription behavior, revenue patterns, and customer retention using SQL Server and Power BI.  
The complete analytical workflow, including data cleaning, transformation, analysis, and reporting, has been implemented to support data-driven business decisions.

---

## Objectives
- Analyze customer churn and retention trends
- Identify key factors contributing to customer churn
- Perform revenue and customer behavior analysis
- Build interactive dashboards for actionable insights

---

## Technology Stack
- Database: SQL Server (SSMS)
- Data Analysis Language: SQL
- Data Visualization: Power BI
- Tools: Power BI Desktop

---

## Data Processing and Analysis (SQL Server)

All SQL operations are organized within a single, well-documented SQL script.

### 1. Data Exploration and Cleaning
- Identified and handled null values
- Removed inconsistent and invalid records
- Prepared clean data for analysis

### 2. Data Transformation
- Inserted cleaned data into a production table (`prod_Churn`)
- Ensured data integrity and consistency

### 3. Basic Customer Analysis
- Total number of customers
- Average age of customers
- Customer distribution by state
- Customer count and percentage by gender

### 4. Customer Subscription Analysis
- Customers using internet services
- Customers using unlimited data plans
- Popular internet types
- Customers with additional services (TV, Music, Backup)
- Customer distribution by contract type with percentages

### 5. Revenue Analysis
- Average monthly charges by contract type
- Total revenue generated per state
- Top 10 highest-paying customers
- Customers with unusually high extra data charges
- Revenue contribution by customer status

### 6. Churn Analysis
- Total churned versus active customers
- Churn rate by internet type
- Top churn categories
- Primary churn reasons

### 7. Customer Behavior Analysis
- Average tenure by contract type
- Identification of customers likely to churn (low tenure and high charges)
- Relationship between high charges and churn

### 8. Advanced SQL Analysis
- Ranking customers based on revenue
- Running total of revenue by state
- Top three churn reasons for each state

---

## SQL Views for Power BI

The following views were created to support Power BI reporting:

```sql
CREATE VIEW vw_ChurnData AS
SELECT *
FROM prod_Churn
WHERE Customer_Status IN ('Churned', 'Stayed');

CREATE VIEW vw_JoinData AS
SELECT *
FROM prod_Churn
WHERE Customer_Status = 'Joined';


## Power BI Analysis

The Power BI dashboard is connected directly to SQL Server views and provides interactive visual insights into customer churn, revenue, and behavior.

### Data Source
- SQL Server
- Views Used:
  - vw_ChurnData (Churned and Stayed customers)
  - vw_JoinData (Newly joined customers)

### Key KPIs
- Total Customers
- New Joiners
- Total Churned Customers
- Churn Rate (%)

### Dashboard Visuals
- Churn distribution by gender
- Total customers and churn rate by age group
- Churn rate by state (Top contributors)
- Churn rate by internet type
- Churn rate by payment method
- Churn rate by contract type
- Churn distribution by churn category
- Customer tenure vs churn analysis

### Analysis Highlights
- Month-to-month contracts show the highest churn rate
- Fiber optic users have higher churn compared to other internet types
- Customers with low tenure and high monthly charges are more likely to churn
- Churn reasons and patterns vary significantly across states

### Purpose of Power BI Dashboard
- Enable interactive exploration of churn data
- Support business decision-making with visual insights
- Identify high-risk customer segments
- Monitor churn trends and revenue impact

