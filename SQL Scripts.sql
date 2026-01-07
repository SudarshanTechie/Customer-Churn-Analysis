use db_churn_analysis
select * from Customer_Data;

-- Data Exploration Check Nulls

SELECT 
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS Customer_ID_Null_Count,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Gender_Null_Count,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Age_Null_Count,
    SUM(CASE WHEN Married IS NULL THEN 1 ELSE 0 END) AS Married_Null_Count,
    SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS State_Null_Count,
    SUM(CASE WHEN Number_of_Referrals IS NULL THEN 1 ELSE 0 END) AS Number_of_Referrals_Null_Count,
    SUM(CASE WHEN Tenure_in_Months IS NULL THEN 1 ELSE 0 END) AS Tenure_in_Months_Null_Count,
    SUM(CASE WHEN Value_Deal IS NULL THEN 1 ELSE 0 END) AS Value_Deal_Null_Count,
    SUM(CASE WHEN Phone_Service IS NULL THEN 1 ELSE 0 END) AS Phone_Service_Null_Count,
    SUM(CASE WHEN Multiple_Lines IS NULL THEN 1 ELSE 0 END) AS Multiple_Lines_Null_Count,
    SUM(CASE WHEN Internet_Service IS NULL THEN 1 ELSE 0 END) AS Internet_Service_Null_Count,
    SUM(CASE WHEN Internet_Type IS NULL THEN 1 ELSE 0 END) AS Internet_Type_Null_Count,
    SUM(CASE WHEN Online_Security IS NULL THEN 1 ELSE 0 END) AS Online_Security_Null_Count,
    SUM(CASE WHEN Online_Backup IS NULL THEN 1 ELSE 0 END) AS Online_Backup_Null_Count,
    SUM(CASE WHEN Device_Protection_Plan IS NULL THEN 1 ELSE 0 END) AS Device_Protection_Plan_Null_Count,
    SUM(CASE WHEN Premium_Support IS NULL THEN 1 ELSE 0 END) AS Premium_Support_Null_Count,
    SUM(CASE WHEN Streaming_TV IS NULL THEN 1 ELSE 0 END) AS Streaming_TV_Null_Count,
    SUM(CASE WHEN Streaming_Movies IS NULL THEN 1 ELSE 0 END) AS Streaming_Movies_Null_Count,
    SUM(CASE WHEN Streaming_Music IS NULL THEN 1 ELSE 0 END) AS Streaming_Music_Null_Count,
    SUM(CASE WHEN Unlimited_Data IS NULL THEN 1 ELSE 0 END) AS Unlimited_Data_Null_Count,
    SUM(CASE WHEN Contract IS NULL THEN 1 ELSE 0 END) AS Contract_Null_Count,
    SUM(CASE WHEN Paperless_Billing IS NULL THEN 1 ELSE 0 END) AS Paperless_Billing_Null_Count,
    SUM(CASE WHEN Payment_Method IS NULL THEN 1 ELSE 0 END) AS Payment_Method_Null_Count,
    SUM(CASE WHEN Monthly_Charge IS NULL THEN 1 ELSE 0 END) AS Monthly_Charge_Null_Count,
    SUM(CASE WHEN Total_Charges IS NULL THEN 1 ELSE 0 END) AS Total_Charges_Null_Count,
    SUM(CASE WHEN Total_Refunds IS NULL THEN 1 ELSE 0 END) AS Total_Refunds_Null_Count,
    SUM(CASE WHEN Total_Extra_Data_Charges IS NULL THEN 1 ELSE 0 END) AS Total_Extra_Data_Charges_Null_Count,
    SUM(CASE WHEN Total_Long_Distance_Charges IS NULL THEN 1 ELSE 0 END) AS Total_Long_Distance_Charges_Null_Count,
    SUM(CASE WHEN Total_Revenue IS NULL THEN 1 ELSE 0 END) AS Total_Revenue_Null_Count,
    SUM(CASE WHEN Customer_Status IS NULL THEN 1 ELSE 0 END) AS Customer_Status_Null_Count,
    SUM(CASE WHEN Churn_Category IS NULL THEN 1 ELSE 0 END) AS Churn_Category_Null_Count,
    SUM(CASE WHEN Churn_Reason IS NULL THEN 1 ELSE 0 END) AS Churn_Reason_Null_Count
FROM Customer_Data;




-- Remove null and insert the new data into Prod table

SELECT 
    Customer_ID,
    Gender,
    Age,
    Married,
    State,
    Number_of_Referrals,
    Tenure_in_Months,
    ISNULL(Value_Deal, 'None') AS Value_Deal,
    Phone_Service,
    ISNULL(Multiple_Lines, 'No') As Multiple_Lines,
    Internet_Service,
    ISNULL(Internet_Type, 'None') AS Internet_Type,
    ISNULL(Online_Security, 'No') AS Online_Security,
    ISNULL(Online_Backup, 'No') AS Online_Backup,
    ISNULL(Device_Protection_Plan, 'No') AS Device_Protection_Plan,
    ISNULL(Premium_Support, 'No') AS Premium_Support,
    ISNULL(Streaming_TV, 'No') AS Streaming_TV,
    ISNULL(Streaming_Movies, 'No') AS Streaming_Movies,
    ISNULL(Streaming_Music, 'No') AS Streaming_Music,
    ISNULL(Unlimited_Data, 'No') AS Unlimited_Data,
    Contract,
    Paperless_Billing,
    Payment_Method,
    Monthly_Charge,
    Total_Charges,
    Total_Refunds,
    Total_Extra_Data_Charges,
    Total_Long_Distance_Charges,
    Total_Revenue,
    Customer_Status,
    ISNULL(Churn_Category, 'Others') AS Churn_Category,
    ISNULL(Churn_Reason , 'Others') AS Churn_Reason

INTO [db_Churn_analysis].[dbo].[prod_Churn]
FROM [db_Churn_analysis].[dbo].[customer_data];


-- BASIC ANALYSIS


-- Count total customers 
SELECT COUNT(*) AS Total_Customers
FROM prod_churn;

-- Average age of customers 
SELECT AVG(Age) AS Avg_Age
FROM prod_churn;

-- Customers by states 
SELECT State, COUNT(*) AS Total_Customers
FROM prod_churn
GROUP BY State
ORDER BY Total_Customers DESC;

-- total count and percentage of customers based on gender
SELECT Gender, COUNT(Gender) AS TotalCount,
COUNT(Gender) * 100.0 / (SELECT COUNT(*) FROM Customer_Data) AS Percentage
FROM prod_Churn
GROUP BY Gender;


-- CUSTOMER SUBSCRIPTION ANALYSIS


-- How many customers use Internet Service? 

SELECT Internet_Service, COUNT(*) AS Total
FROM prod_churn
GROUP BY Internet_Service;

-- Count customers using Unlimited Data 
SELECT Unlimited_Data, COUNT(*)
FROM prod_churn
GROUP BY Unlimited_Data;

-- Popular Internet Type 
SELECT Internet_Type, COUNT(*) AS Total
FROM prod_churn
GROUP BY Internet_Type
ORDER BY Total DESC;

-- Customers with additional services (TV, Music, Backup)
SELECT 
    SUM(CASE WHEN Streaming_TV = 'Yes' THEN 1 END) AS TV_Users,
    SUM(CASE WHEN Streaming_Music = 'Yes' THEN 1 END) AS Music_Users,
    SUM(CASE WHEN Online_Backup = 'Yes' THEN 1 END) AS Backup_Users
FROM prod_churn;

-- How many customers are using each contract type, and what percentage do they represent?
SELECT Contract, COUNT(Contract) AS TotalCount,
COUNT(Contract) * 100.0 / (SELECT COUNT(*) FROM Customer_Data) AS Percentage
FROM prod_Churn
GROUP BY Contract;



-- REVENUE ANALYSIS


-- Average monthly charge by contract type 
SELECT Contract, AVG(Monthly_Charge) AS Avg_Monthly_Charge
FROM prod_churn
GROUP BY Contract;

-- Total Revenue per State 
SELECT State, SUM(Total_Revenue) AS Total_Revenue
FROM prod_churn
GROUP BY State
ORDER BY Total_Revenue DESC;

-- Top 10 highest paying customers 
SELECT TOP 10 Customer_ID, Total_Revenue
FROM prod_churn
ORDER BY Total_Revenue DESC;

-- Customers with unusually high extra data charges 
SELECT Customer_ID, Total_Extra_Data_Charges
FROM prod_churn
WHERE Total_Extra_Data_Charges > 100;

-- Customer Status-wise Revenue Contribution

SELECT Customer_Status, COUNT(Customer_Status) AS TotalCount,
SUM(Total_Revenue) AS TotalRev,
SUM(Total_Revenue) / (SELECT SUM(Total_Revenue) FROM Customer_Data) * 100 AS RevPercentage
FROM Customer_Data
GROUP BY Customer_Status;



-- CHURN ANALYSIS

-- Total churned vs active customers 
SELECT Customer_Status, COUNT(*) AS Total
FROM prod_churn
GROUP BY Customer_Status;


-- Churn rate by internet type 
SELECT Internet_Type, 
       SUM(CASE WHEN Customer_Status = 'Churned' THEN 1 END) AS Churned,
       COUNT(*) AS Total,
       ROUND(100.0 * SUM(CASE WHEN Customer_Status = 'Churned' THEN 1 END) / COUNT(*), 2) AS Churn_Rate
FROM prod_churn
GROUP BY Internet_Type;

-- Top churn categories 
SELECT Churn_Category, COUNT(*) AS Total
FROM prod_churn
WHERE Customer_Status = 'Churned'
GROUP BY Churn_Category
ORDER BY Total DESC;

-- Main churn reason 
SELECT Churn_Reason, COUNT(*) AS Total
FROM prod_churn
WHERE Customer_Status = 'Churned'
GROUP BY Churn_Reason
ORDER BY Total DESC;



-- CUSTOMER BEHAVIOR INSIGHTS


-- Average tenure by contract type
SELECT Contract, AVG(Tenure_in_Months) AS Avg_Tenure
FROM prod_churn
GROUP BY Contract;

-- Customers likely to churn (low tenure + high charge) 
SELECT Customer_ID, Tenure_in_Months, Monthly_Charge
FROM prod_churn
WHERE Tenure_in_Months < 6 AND Monthly_Charge > 90;

-- High charges vs churn correlation 
SELECT Customer_Status,
       AVG(Monthly_Charge) AS Avg_Monthly_Charge
FROM prod_churn
GROUP BY Customer_Status;



-- ADVANCED ANALYSIS 


-- Rank customers by revenue 
SELECT 
    Customer_ID,
    Total_Revenue,
    RANK() OVER (ORDER BY Total_Revenue DESC) AS Revenue_Rank
FROM prod_churn;

-- Running total of revenue by state 
SELECT 
    State,
    Customer_ID,
    Total_Revenue,
    SUM(Total_Revenue) OVER (PARTITION BY State ORDER BY Total_Revenue DESC) AS Running_Revenue
FROM prod_churn;

-- Top 3 churn reasons in each state 
SELECT *
FROM (
    SELECT 
        State,
        Churn_Reason,
        COUNT(*) AS Total,
        DENSE_RANK() OVER (PARTITION BY State ORDER BY COUNT(*) DESC) AS Rank_Reason
    FROM prod_churn
    WHERE Customer_Status = 'Churned'
    GROUP BY State, Churn_Reason
) t
WHERE Rank_Reason <= 3;



-- Create View for Power BI
Create View vw_ChurnData as
select * from prod_Churn where Customer_Status In ('Churned', 'Stayed')


Create View vw_JoinData as
	select * from prod_Churn where Customer_Status = 'Joined'