WITH ReceiverStats AS (
    SELECT 
        nameDest,
        COUNT(DISTINCT nameOrig) as unique_senders,
        COUNT(*) as total_transfers_received,
        SUM(amount) as total_volume_received
    FROM transactions
    WHERE transaction_type = 'TRANSFER'
    GROUP BY nameDest
)
SELECT * 
FROM ReceiverStats
WHERE unique_senders > 1
ORDER BY total_volume_received DESC
LIMIT 10;