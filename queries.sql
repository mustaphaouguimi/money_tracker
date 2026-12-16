SELECT * FROM transactions;

SELECT * FROM transactions WHERE amount > 500;

SELECT * FROM transactions WHERE type = 'income';

SELECT * FROM transactions WHERE type = "expense";

INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
VALUES (
        100,
        'coiffeur',
        "expense",
        "2026-12-12 14:45:25",
        5
    );

SELECT * FROM transactions WHERE amount <= 200;

SELECT * FROM transactions WHERE type = "income";

DELETE FROM transactions WHERE id = 1;

SELECT * FROM transactions;

SELECT * FROM transactions WHERE categories_id = 1;

SELECT * FROM transactions WHERE categories_id = 5;

SELECT *
FROM transactions
WHERE
    transaction_date BETWEEN "2026-08-01 15:45:23" AND "2026-11-13 15:45:23";

SELECT * FROM transactions WHERE description = "cafe";

SELECT * from transactions where description = "travel to marrakech";

SELECT *
FROM transactions
WHERE
    description LIKE '%to%';

SELECT * from transactions where description LIKE 'Sa%';    

SELECT * FROM transactions ORDER BY transaction_date;

SELECT * FROM transactions ORDER BY amount;

SELECT * FROM transactions WHERE type = 'expense' ORDER BY amount;

SELECT * FROM transactions WHERE type = 'expense' ORDER BY amount ASC;

SELECT * FROM transactions where type = "expense" ORDER BY amount DESC;

SELECT * FROM transactions ORDER BY amount DESC LIMIT 5;

SELECT * FROM transactions ORDER BY transaction_date DESC;

SELECT COUNT(*) FROM transactions;
SELECT COUNT(*) FROM categories;

SELECT SUM(amount) FROM transactions;

SELECT AVG(amount) FROM transactions;

SELECT SUM(amount) FROM transactions WHERE `type` = "income";

SELECT sum(amount) FROM transactions WHERE `type` = "expense";

SELECT MAX(amount) AS mx_amount, MIN(amount) AS min_amount
FROM transactions;

SELECT SUM(
        CASE
            WHEN type = 'income' THEN amount
            ELSE 0
        END
    ) - SUM(
        CASE
            WHEN type = 'expense' THEN amount
            ELSE 0
        END
    ) AS solde_actuel
FROM transactions;

SELECT MAX(amount) AS plus_elvee
FROM transactions
WHERE
    `type` = 'expense';

SELECT MIN(amount) as moins_elvee
FROM transactions
WHERE
    `type` = 'expense';

SELECT COALESCE(SUM(amount), 0) as dep_octeber
FROM transactions
WHERE
    YEAR(transaction_date) = 2026
    AND MONTH(transaction_date) = 11;

SELECT COALESCE(sum(amount), 0) as dep_dec
FROM transactions
WHERE
    YEAR(transaction_date) = 2026
    AND MONTH(transaction_date) = 12;

SELECT sum(amount) as rev_dec
FROM transactions
WHERE
    type = 'income' AND 
    YEAR(transaction_date) = 2026
    AND MONTH(transaction_date) = 12;
 SELECT SUM(amount) FROM transactions WHERE type='expense' AND YEAR(transaction_date)=2026 AND MONTH(transaction_date)=11;

SELECT * FROM transactions ORDER BY transaction_date DESC;



