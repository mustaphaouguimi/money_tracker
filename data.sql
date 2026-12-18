INSERT INTO
    categories (name, description)
VALUES ('name1', 'description1');

INSERT INTO
    categories (name, description)
values (
        'food',
        'Expenses related to food'
    );

INSERT INTO
    categories (name, description)
VALUES (
        'transport',
        'Transportation costs'
    );

insert into
    categories (name, description)
VALUES (
        'shopping',
        'Purchases and personal items'
    ),
    ('bill','wather electricity internet ...');


INSERT INTO
    categories (name, description)
VALUES (
        'Entertainment',
        'Movies, games and activities'
    );

INSERT INTO
    categories (name, description)
VALUES ('Health', 'Medical expenses');

INSERT INTO
    categories (name, description)
VALUES ('Salary', 'monthley salery');

INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
VALUES (
        5000,
        'descriptionamoont',
        'income',
        1
    );

UPDATE transactions
SET
    transaction_date = CURRENT_TIMESTAMP
WHERE
    transaction_date is NULL;

ALTER TABLE transactions
MODIFY COLUMN transaction_date TIMESTAMP NOT NULL;
UPDATE categories SET description= 'water electricity internet ...' WHERE id=9;
ALTER TABLE transactions MODIFY COLUMN amount DECIMAL NOT NULL CHECK(amount > 0);
ALTER TABLE categories MODIFY COLUMN name VARCHAR(50) NOT NULL UNIQUE;
DELETE FROM categories where id=8;
INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
values (
        600,
        'Weekly food shopping',
        'expense',
        '2026-12-7',
        2
    );
INSERT INTO transactions (amount,description,type,transaction_date,categories_id) VALUES(200,'visit parents','expense','2026-12-10 12:20:00',6);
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
        'Monthly transport',
        'expense',
        '2026-12-01',
        3
    );

INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
VALUES (
        200,
        'new shoes',
        'expense',
        '2026-11-15',
        4
    );

INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
VALUES (
        6000,
        'december salary',
        'income',
        '2026-12-01',
        7
    );

INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
VALUES (
        500,
        'travel to marrakech',
        'expense',
        '2026-08-01',
        5
    ),
    (100,'hammam','expense','2026-11-30 20:15:12',6),
    (200,'shopping','expense','2026-11-29 11:45:00',5),
(500, 'Monthly salary', 'income', '2026-11-27 09:00:00', 2),
(80, 'Grocery shopping', 'expense', '2026-11-26 16:20:00', 5),
(1200, 'Freelance project', 'income', '2026-11-25 14:00:00', 2),
(350, 'Restaurant', 'expense', '2026-11-24 20:15:00', 3),
(100, 'Taxi', 'expense', '2026-11-23 08:30:00', 4),
(250, 'Clothing', 'expense', '2026-11-22 17:45:00', 5),
(300, 'Online course', 'expense', '2026-11-21 12:00:00', 6),
(450, 'Car maintenance', 'expense', '2026-11-18 10:00:00', 4),
(1500, 'Project payment', 'income', '2026-11-17 13:45:00', 2),
(60, 'Coffee shop', 'expense', '2026-11-16 09:20:00', 3),
(400, 'Book purchase', 'expense', '2026-11-14 14:30:00', 6),
(2500, 'November salary', 'income', '2026-11-13 08:00:00', 2),
(130, 'Public transport', 'expense', '2026-11-12 07:45:00', 4),
(180, 'Home supplies', 'expense', '2026-11-11 16:10:00', 5),
(600, 'Website development', 'income', '2026-11-10 12:30:00', 2),
(450, 'Restaurant dinner', 'expense', '2026-11-21 19:30:00', 3),
(400, 'Consulting service', 'income', '2026-11-30 20:30:00', 2)
;

SELECT count(*)  FROM transactions;
INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
VALUES (
        200,
        'cafe',
        'expense',
        '2026-11-30',
        5
    );

INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
VALUES (
        15,
        'tackos',
        'expense',
        '2026-12-10',
        2
    );

INSERT INTO
    transactions (
        amount,
        description,
        type,
        transaction_date,
        categories_id
    )
VALUES (
        300,
        'teeth care',
        'expense',
        "2026-12-01",
        6
    );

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
        'pizza',
        'expense',
        "2026-12-13",
        2
    );

UPDATE transactions
SET
    transaction_date = "2026-12-13 12:45:23"
WHERE
    id = 10;

UPDATE transactions
SET
    transaction_date = "2026-12-13 10:45:23"
WHERE
    id = 13;

UPDATE transactions
SET
    transaction_date = "2026-12-13 16:45:23"
WHERE
    id = 12;

UPDATE transactions
SET
    transaction_date = "2026-11-13 15:45:23"
WHERE
    id = 9;

UPDATE transactions
SET
    transaction_date = "2026-10-13 15:45:23"
WHERE
    id = 2;

UPDATE transactions
SET
    transaction_date = "2026-08-01 15:45:23"
WHERE
    id = 5;

SELECT * FROM categories;


select * from transactions;

DELETE FROM categories WHERE id=1;
UPDATE transactions SET amount=-12  WHERE id=7;

UPDATE transactions SET amount=120 WHERE id=5;

UPDATE transactions SET amount=500 WHERE id=5;



DELETE FROM transactions WHERE id=5;


SELECT * FROM transactions;
UPDATE transactions set categories_id=3 where description= 'tackos' OR description='pizza' ;





