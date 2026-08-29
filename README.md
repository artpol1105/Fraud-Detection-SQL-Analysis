# Financial Fraud Detection & Data Audit (Advanced SQL)

## Project Overview
This project is an end-to-end SQL-based analysis of the PaySim synthetic financial dataset, containing over 6.3 million transactional records. The primary objective is to investigate fraudulent patterns, map money laundering networks, and perform a deep data audit to engineer an ML-ready feature mart. 

Rather than blindly trusting the data, this project emphasizes **critical data auditing**, identifying both real-world financial fraud heuristics (like smurfing) and critical synthetic artifacts (Data Leakage) embedded within the dataset generator.

## Tech Stack
* **Database:** PostgreSQL (Locally hosted)
* **IDE:** DBeaver
* **Techniques:** Advanced SQL (Window Functions, Recursive-style CTEs, Complex Joins, Data Aggregation, Indexing)

## Dataset
* **Source:** PaySim1 (Kaggle)
* **Volume:** 6,362,620 rows
* **Domain:** Fintech / Mobile Money Transactions
* **Class Imbalance:** Extreme. Only **0.129%** (8,213) of the transactions are marked as fraudulent.

## Key Analytical Highlights

### 1. Network Analysis (Money Mules)
Utilized complex CTEs to identify "transit" accounts used in money laundering (smurfing). The analysis successfully mapped out receiving accounts that aggregated massive volumes of funds from up to 22 different unique senders before attempting cash-outs.

![Money Mules Network](images/mules_network.png)

### 2. Rule-Based Fraud Detection & Data Auditing
Developed deterministic business rules to catch fraud and conducted a rigorous data audit that uncovered massive synthetic data leakages:
* **The "Account Draining" Artifact:** Discovered that in 97.6% of the fraud cases (8,018 out of 8,213), the transaction amount exactly matched the origin account's balance down to the cent. While account draining is a real fraud heuristic, the 100% precision rate identified this as a hardcoded **Data Leakage** in the PaySim generator. 

![Data Leakage Discovery](images/data_leakage.png)

* **The "Frozen Balance" Anomaly:** Identified systemic bugs where fraudulent `TRANSFER` and `CASH_OUT` operations were approved, yet the destination account balances (`oldbalanceDest` / `newbalanceDest`) remained frozen at strictly 0.00. 
* **Transit Pairs:** Built self-joining queries to track funds moving from a victim $\rightarrow$ mule account $\rightarrow$ cash-out endpoint within the same hour (`step`).

### 3. Feature Engineering for Machine Learning
Transformed the raw transactional log into a flattened, client-level Data Mart (`VIEW`) designed specifically for predictive modeling (Random Forest, XGBoost). 

![ML Feature Mart View](images/ml_feature_mart.png)

Engineered advanced features including:
* **Utilization Ratios:** `amount / NULLIF(oldbalanceOrg, 0)` to safely calculate how much of the available balance was compromised.
* **Time-Series Approximations:** Extracted night-time transaction frequencies using modulo arithmetic (`MOD(step, 24)`) without standard timestamp functions.
* **Balance Discrepancies:** Calculated mathematical deviations where `oldbalance - amount` did not equal `newbalance`.
* **Network Risk Flags:** Boolean flags indicating if a user interacted with known high-volume mule accounts.

## Repository Structure
```text
├── data/
│   └── paysim.csv                       # Ignored in Git (500MB+)
├── sql_scripts/
│   ├── 1_ddl_and_import.sql             # Schema creation, optimized COPY ingestion, B-Tree Indexing
│   ├── 2_data_profiling.sql             # Class imbalance and anomaly detection
│   ├── 3_behavioral_patterns.sql        # Window functions for velocity checks
│   ├── 4_network_analysis.sql           # CTEs mapping multi-sender transit accounts
│   ├── 5_rule_based_fraud_detection.sql # Fraud heuristics and Data Leakage auditing
│   └── 6_feature_engineering.sql        # ML-ready Data Mart generation
├── .gitignore
└── README.md
```

## How to Run
Clone this repository.

Download the PS_20174392719_1491204439457_log.csv dataset from Kaggle, rename it to paysim.csv, and place it in the data/ directory.

Execute the SQL scripts in numerical order within your PostgreSQL environment to recreate the database, indexes, and analytical views.

## Author
### Artem Shcherbinin
* 3nd-year Computer Science Student at KNEU (IITE)
* Aspiring Data Analyst / Data Scientist 
* Stack: Python (Pandas, Scikit-Learn, NumPy, MatPlotLib, Seaborn, Plotly), SQL (PostgreSQL, MySQL, Microsoft SQL Server), Power BI, Tableau
