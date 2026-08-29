DROP VIEW IF EXISTS ml_feature_mart;

CREATE VIEW ml_feature_mart AS
SELECT 
    nameOrig AS client_id,
    
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN transaction_type = 'TRANSFER' THEN 1 ELSE 0 END) AS transfer_count,
    SUM(CASE WHEN transaction_type = 'CASH_OUT' THEN 1 ELSE 0 END) AS cashout_count,
    ROUND(MAX(amount), 2) AS max_transaction_amount,
    

    SUM(CASE WHEN amount = oldbalanceOrg AND amount > 0 THEN 1 ELSE 0 END) AS full_account_drain_count,
    

    SUM(CASE WHEN ABS(oldbalanceOrg - amount - newbalanceOrig) > 1 THEN 1 ELSE 0 END) AS balance_error_count,
    

    ROUND(MAX(amount / NULLIF(oldbalanceOrg, 0)), 4) AS max_utilization_ratio,
    

    SUM(CASE WHEN MOD(step, 24) BETWEEN 0 AND 6 THEN 1 ELSE 0 END) AS night_time_transactions,
    
    MAX(CASE WHEN nameDest IN (
        SELECT nameDest 
        FROM transactions 
        WHERE transaction_type = 'TRANSFER' 
        GROUP BY nameDest 
        HAVING COUNT(DISTINCT nameOrig) > 5
    ) THEN 1 ELSE 0 END) AS sent_to_mule_flag,
    
    MAX(isFraud) AS target_is_fraud

FROM transactions
GROUP BY nameOrig;