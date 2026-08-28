SELECT 
    transaction_type, 
    COUNT(*) AS total_transactions, 
    ROUND(AVG(amount), 2) AS avg_amount,
    ROUND(SUM(amount), 2) AS total_volume
FROM transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;

SELECT 
    isFraud, 
    COUNT(*) AS total_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM transactions), 4) AS percentage
FROM transactions
GROUP BY isFraud;


SELECT 
    transaction_type,
    COUNT(*) AS anomalous_rows
FROM transactions
WHERE transaction_type IN ('CASH_OUT', 'TRANSFER')
  AND oldbalanceOrg - amount != newbalanceOrig
GROUP BY transaction_type;