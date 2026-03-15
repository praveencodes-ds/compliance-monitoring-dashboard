/* COMPLIANCE MONITORING ANALYSIS PROJECT */

DROP TABLE IF EXISTS compliance;
CREATE TABLE compliance 
		(Transaction_ID VARCHAR(50),
		 Timestamp DATE,
		 User_ID VARCHAR(50),
		 KYC_Status TEXT,
		 Amount INT,
		 Device_ID VARCHAR(50),
		 Location TEXT,
		 Status TEXT
		);
SELECT * FROM Compliance;
SELECT COUNT(*) FROM Compliance;


-- 1 : Overall Compliance Rate (Find the percentage of verified KYC transactions.)
SELECT 
ROUND(
SUM(CASE WHEN kyc_status = 'Verified' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
) AS compliance_rate
FROM compliance;

-- 2 : High Value Non-KYC Transactions (Transactions above a threshold without KYC verification.)
SELECT 
	COUNT(*) AS high_value_non_kyc_transactions
FROM compliance
WHERE amount > 10000
AND kyc_status <> 'Verified';

-- 3 : KYC Distribution
SELECT kyc_status,
	COUNT(*) AS transactions,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),2) AS percentage
FROM compliance
GROUP BY kyc_status;

-- 4 : Compliance Rate by Location.
SELECT location,
	ROUND(SUM(CASE WHEN kyc_status = 'Verified' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
		) AS compliance_rate
FROM compliance
GROUP BY location
ORDER BY compliance_rate DESC;

-- 5 : Monthly High-Value Transaction Trend.
SELECT 
	DATE_TRUNC('month', timestamp) AS month,
	COUNT(*) AS high_value_transactions
FROM compliance
WHERE amount > 10000
GROUP BY month
ORDER BY month;

-- 6 : Device Activity.
SELECT device_id,
	COUNT(*) AS transaction_count
FROM compliance
GROUP BY device_id
ORDER BY transaction_count DESC;

-- 7 : Monthly Compliance Trend.
SELECT 
	DATE_TRUNC('month', timestamp) AS month,
	ROUND(SUM(CASE WHEN kyc_status = 'Verified' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
		) AS compliance_rate
FROM compliance
GROUP BY month
ORDER BY month;



SELECT * FROM compliance;

