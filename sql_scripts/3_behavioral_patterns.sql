WITH UserVelocity AS (
    SELECT 
        nameOrig,
        step,
        amount,
        transaction_type,
        LAG(step) OVER (PARTITION BY nameOrig ORDER BY step) as previous_step
    FROM transactions
    WHERE transaction_type IN ('TRANSFER', 'CASH_OUT')
)

SELECT 
    nameOrig,
    COUNT(*) as rapid_transactions_count,
    SUM(amount) as total_rapid_amount
FROM UserVelocity
WHERE step - previous_step <= 1 
GROUP BY nameOrig
HAVING COUNT(*) > 1
ORDER BY total_rapid_amount DESC
LIMIT 10;