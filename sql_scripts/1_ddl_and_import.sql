DROP TABLE IF EXISTS transactions;

CREATE TABLE transactions (
    step INT,
    transaction_type VARCHAR(20),
    amount NUMERIC(15, 2),
    nameOrig VARCHAR(50),
    oldbalanceOrg NUMERIC(15, 2),
    newbalanceOrig NUMERIC(15, 2),
    nameDest VARCHAR(50),
    oldbalanceDest NUMERIC(15, 2),
    newbalanceDest NUMERIC(15, 2),
    isFraud INT,
    isFlaggedFraud INT
);


COPY transactions
FROM 'D:\pet_projects\Fraud-Detection-SQL-Analysis\data\paysim.csv'
DELIMITER ','
CSV HEADER;

CREATE INDEX idx_nameorig ON transactions(nameOrig);
CREATE INDEX idx_namedest ON transactions(nameDest);
CREATE INDEX idx_transaction_type ON transactions(transaction_type);