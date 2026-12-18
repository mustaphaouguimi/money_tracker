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
    transaction_date BETWEEN "2026-08-01" AND "2026-11-13 ";

SELECT * FROM transactions WHERE description = "cafe";

SELECT * from transactions where description = "travel to marrakech";

SELECT *
FROM transactions
WHERE
    description LIKE '%to%';

DELETE FROM transactions WHERE id=34;    

UPDATE  transactions set transaction_date='2026-09-09 20:30:00' where id=17;
SELECT * from transactions where description LIKE 'ham%';    

SELECT * FROM transactions ORDER BY transaction_date;

SELECT * FROM transactions ORDER BY amount;

SELECT * FROM transactions WHERE type = 'expense' ORDER BY amount;

SELECT * FROM transactions WHERE type = 'expense' ORDER BY amount ASC;

SELECT * FROM transactions where type = "expense" ORDER BY amount DESC;

SELECT * FROM transactions ORDER BY amount DESC LIMIT 5;
SELECT * FROM transactions WHERE `type`= 'expense';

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

SELECT MAX(amount) as moins_elvee
FROM transactions
WHERE
    `type` = 'income';

SELECT SUM(amount) as dep_octeber
FROM transactions
WHERE
    YEAR(transaction_date) = 2026
    AND MONTH(transaction_date) = 12 AND `type`='expense';
    

SELECT sum(amount) as dep_dec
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



SELECT * FROM transactions INNER JOIN categories;

SELECT  transactions.amount,transactions.transaction_date,transactions.description ,categories.name FROM transactions RIGHT JOIN categories ON transactions.categories_id=categories.id;
SELECT transactions.amount,transactions.description,categories.name from transactions LEFT JOIN categories ON transactions.categories_id=categories.id;

SELECT transactions.amount,transactions.description,categories.name from categories LEFT JOIN transactions ON transactions.categories_id=categories.id ;


SELECT categories.name , COUNT(transactions.categories_id) as nbr_trs FROM transactions LEFT JOIN categories ON transactions.categories_id=categories.id GROUP BY categories.id,categories.name;
SELECT categories.name , COUNT(transactions.categories_id) as nbr_trs FROM transactions RIGHT JOIN categories ON transactions.categories_id=categories.id GROUP BY categories.id,categories.name;
SELECT categories.name , COUNT(transactions.categories_id) as nbr_trs FROM transactions INNER JOIN categories ON transactions.categories_id=categories.id GROUP BY categories.id,categories.name ORDER BY nbr_trs DESC ;
 SELECT categories.name,categories.description,categories.id FROM categories  LEFT JOIN transactions ON transactions.categories_id=categories.id WHERE transactions.categories_id IS NULL;
SELECT categories.name, categories.description,transactions.amount,transactions.description FROM categories left join transactions on transactions.categories_id=categories.id UNION SELECT categories.name, categories.description,transactions.amount,transactions.description FROM categories RIGHT join transactions on transactions.categories_id=categories.id;
SELECT categories.name, SUM(transactions.amount) AS revenu from categories  JOIN transactions ON transactions.categories_id=categories.id WHERE transactions.`type`='income' GROUP BY categories.name; 
SELECT categories.name, SUM(transactions.amount) from categories  JOIN transactions ON transactions.categories_id=categories.id WHERE transactions.`type`='expense' GROUP BY categories.name; 
SELECT categories.name categorie,SUM(transactions.amount) AS depense from categories  JOIN transactions ON transactions.categories_id=categories.id WHERE transactions.`type`='expense' GROUP BY categories.name HAVING depense > 1000;

SELECT AVG(amount) FROM transactions WHERE `type`='expense';

SELECT categories.name, AVG(transactions.amount) from categories JOIN transactions on transactions.categories_id=categories.id where transactions.`type`='expense' GROUP BY categories.name HAVING SUM(transactions.amount)> AVG(transactions.amount);
select categories.name, SUM(transactions.amount) as dr from categories join transactions on transactions.categories_id=categories.id WHERE transactions.`type`='income' GROUP BY categories.name HAVING dr >5000;

SELECT  SUM(transactions.amount) as depense, MONTH(transactions.transaction_date) as mois from categories join transactions ON transactions.categories_id=categories.id WHERE transactions.`type`='expense' GROUP BY mois ORDER BY depense DESC LIMIT 1  ;
SELECT  SUM(transactions.amount) as depense, MONTH(transactions.transaction_date) as mois from categories join transactions ON transactions.categories_id=categories.id WHERE transactions.`type`='expense' and MONTH(transaction_date) BETWEEN 11 AND 12 GROUP BY mois ORDER BY depense;
SELECT SUM(transactions.amount)  FROM transactions WHERE MONTH(transaction_date) =12 and transactions.`type`='expense';
SELECT * from transactions;

SELECT * FROM transactions;
UPDATE transactions SET amount=1000 WHERE id=9;
SELECT * FROM categories;
SELECT sum(amount) FROM transactions WHERE `type`='expense' and transactions.categories_id=5;
SELECT sum(amount) FROM transactions WHERE `type`='income' AND transactions.categories_id=2;
UPDATE transactions SET categories_id=2 WHERE id=8;