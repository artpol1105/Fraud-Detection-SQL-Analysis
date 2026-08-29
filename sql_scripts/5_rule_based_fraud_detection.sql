SELECT 
    t1.step,
    t1.nameOrig AS victim,
    t1.nameDest AS mule_account,
    t1.amount AS transfer_amount,
    t2.nameDest AS cashout_endpoint
FROM transactions t1
JOIN transactions t2 
  ON t1.nameDest = t2.nameOrig 
  AND t1.step = t2.step
WHERE t1.transaction_type = 'TRANSFER'
  AND t2.transaction_type = 'CASH_OUT'
  AND t1.amount = t2.amount
LIMIT 10;

SELECT 
    transaction_type,
    COUNT(*) as total_drain_attempts,
    SUM(isFraud) as actual_fraud_cases,
    ROUND(SUM(isFraud) * 100.0 / COUNT(*), 2) as fraud_percentage
FROM transactions
WHERE amount = oldbalanceOrg 
  AND amount > 0
GROUP BY transaction_type
ORDER BY fraud_percentage DESC;

SELECT 
    transaction_type,
    COUNT(*) as rule_violations,
    SUM(isFraud) as confirmed_fraud
FROM transactions
WHERE amount > oldbalanceOrg
  AND oldbalanceOrg > 0
GROUP BY transaction_type
ORDER BY rule_violations DESC;

SELECT 
    transaction_type,
    COUNT(*) as total_cases,
    SUM(isFraud) as actual_fraud_caught,
    ROUND(SUM(isFraud) * 100.0 / COUNT(*), 2) as precision_rate
FROM transactions
WHERE transaction_type IN ('TRANSFER', 'CASH_OUT')
  AND amount > 0
  AND oldbalanceDest = 0
  AND newbalanceDest = 0
GROUP BY transaction_type;