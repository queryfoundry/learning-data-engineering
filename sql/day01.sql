-- Day 1: SQL basics (synthetic banking data)

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_id    INT,
    txn_date       DATE,
    merchant       VARCHAR(50),
    amount         NUMERIC(10,2),
    channel        VARCHAR(20),
    is_fraud       BOOLEAN
);

INSERT INTO transactions VALUES
(1, 101, '2026-12-01', 'Amazon',          49.99, 'online', FALSE),
(2, 102, '2026-12-01', 'Tim Hortons',      6.45, 'pos',    FALSE),
(3, 101, '2026-12-02', 'Electronics Co', 1899.00, 'online', TRUE),
(4, 103, '2026-12-02', 'Shell',           72.10, 'pos',    FALSE),
(5, 104, '2026-12-03', 'Netflix',         16.99, 'online', FALSE),
(6, 102, '2026-12-03', 'Luxury Watches', 4500.00, 'online', TRUE),
(7, 105, '2026-12-04', 'Loblaws',        132.80, 'pos',    FALSE),
(8, 103, '2026-12-04', 'Uber',            23.50, 'online', FALSE),
(9, 104, '2026-12-05', 'ATM Withdrawal', 300.00, 'atm',    FALSE),
(10,105, '2026-12-05', 'Crypto Exchange',2750.00, 'online', TRUE);

-- My assignment queries
-- 1. Fraud transactions: customer_id, merchant, amount
SELECT customer_id, merchant, amount
FROM transactions
WHERE is_fraud = TRUE;

-- 2. POS transactions under 50
select * from transactions 
where channel = 'pos' And amount < 50;



-- 3. The 3 most recent transactions
select * from transactions 
order by txn_date desc, transaction_id desc
limit 3;

-- 4. Online transactions from customer 101 or 102
select * from transactions 
where (customer_id = 101 or customer_id = 102) 
And channel = 'online'
  