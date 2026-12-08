BEGIN;

CREATE TABLE productss (
    product_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0) -- Количество на складе
);

CREATE TABLE order_history (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products (product_id),
    quantity_changed INT NOT NULL,
    notes VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO productss (product_id, name, quantity) VALUES
(1, 'Ноутбук', 20),
(2, 'Смартфон', 50);
COMMIT;

BEGIN;

UPDATE productss
SET quantity=quantity -5
WHERE name ='Ноутбук'

INSERT INTO order_history
(product_id, quantity_changed, notes)
VALUES
(1, -5, 'Продажа 5 ноутбуков');

COMMIT;
BEGIN;
INSERT into order_history
(product_id, quantity_changed, notes)
VALUES
(2, -100, 'попытка продажи 100');

UPDATE productss
SET quantity = quantity - 100
WHERE product_id = 2;
ROLLBACK;

begin;

UPDATE productss
SET quantity = quantity-2
WHERE name= 'Ноутбук'

ROLLBACK;