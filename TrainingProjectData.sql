USE payment_db;

INSERT INTO payment_info 
(id, balance, billing_address, card_number, card_type, cvv, expiration_date, is_default, postal_code)
VALUES
(1,
 500.00,
 'Ramallah - Main Street',
 '4111111111111111',
 'VISA',
 '123',
 '2028-12-01',
 1,
 '00970'
);
INSERT INTO payment_info
(id, balance, billing_address, card_number, card_type, cvv, expiration_date, is_default, postal_code)
VALUES
(2, 500.00, 'Ramallah Main Street', '4111 1111 1111 1111', 'VISA', '123', '2028-12-01', 1, '00970');
SELECT * FROM payment_info;

use watches_db;
INSERT INTO user (id, deleted, email, password, phone, username)
VALUES (100, 0, 'admin@test.com',
'$2a$10$8dxbJf/uHCE21R3GI80IwumTxSBJudiisai8BZtz1uHrmCAZfquza',
'0599999999',
'admin');
INSERT INTO admin (id)
VALUES (100);
SELECT * FROM user;
INSERT INTO user_roles (user_id, roles)
VALUES (1, 'OWNER');
DELETE FROM user_roles
WHERE user_id = 1 AND roles = 'CUSTOMER';
SELECT id, email, username, password FROM user WHERE id = 1;
UPDATE user
SET password = '$2a$10$XHRHWwp.XB85qOQxrJMZ9.6VX3s63dGVjdyy/mh1kO0UsvuU8v.v.'
WHERE id = 1;
INSERT INTO user_roles (user_id, roles)
VALUES (100, 'OWNER');
SELECT * from user;
UPDATE user
SET 
    username = 'Saba Ibrahimm',
    email = 'Saba.ibrahim@royal.com',
    phone = '0594796653'
WHERE id = 2;
INSERT INTO orders (id, placed_at, status, updated_at, customer_id) VALUES
(10,'2024-01-15 10:22:00','REQUESTED','2024-01-15 10:22:00',2),
(11,'2024-03-10 14:35:00','REQUESTED','2024-03-10 14:35:00',3),
(12,'2024-06-21 17:10:00','REQUESTED','2024-06-21 17:10:00',2),
(13,'2024-09-05 11:45:00','REQUESTED','2024-09-05 11:45:00',3),
(14,'2024-12-28 19:30:00','REQUESTED','2024-12-28 19:30:00',2),

(15,'2025-01-08 09:10:00','REQUESTED','2025-01-08 09:10:00',3),
(16,'2025-02-14 13:25:00','REQUESTED','2025-02-14 13:25:00',2),
(17,'2025-03-03 16:50:00','REQUESTED','2025-03-03 16:50:00',3),
(18,'2025-05-19 18:40:00','REQUESTED','2025-05-19 18:40:00',2),
(19,'2025-07-07 15:15:00','REQUESTED','2025-07-07 15:15:00',3),

(20,'2026-01-04 08:30:00','REQUESTED','2026-01-04 08:30:00',2),
(21,'2026-02-11 14:10:00','REQUESTED','2026-02-11 14:10:00',3),
(22,'2026-03-10 09:45:00','REQUESTED','2026-03-10 09:45:00',2),
(23,'2026-03-11 13:20:00','REQUESTED','2026-03-11 13:20:00',3),
(24,'2026-03-12 10:30:00','REQUESTED','2026-03-12 10:30:00',2),
(25,'2026-03-12 15:10:00','REQUESTED','2026-03-12 15:10:00',3),
(26,'2026-03-13 11:40:00','REQUESTED','2026-03-13 11:40:00',2),
(27,'2026-03-13 16:25:00','REQUESTED','2026-03-13 16:25:00',3);

INSERT INTO order_items (id, price_at_purchase, quantity, order_id, product_id) VALUES
(1, 120.00, 1, 10, 1),
(2, 95.50, 2, 11, 2),
(3, 210.00, 1, 12, 3),
(4, 150.00, 1, 13, 4),
(5, 175.75, 2, 14, 5),

(6, 120.00, 1, 15, 1),
(7, 95.50, 1, 16, 2),
(8, 210.00, 2, 17, 3),
(9, 150.00, 1, 18, 4),
(10, 175.75, 1, 19, 5),

(11, 120.00, 2, 20, 1),
(12, 95.50, 1, 21, 2),
(13, 210.00, 1, 22, 3),
(14, 150.00, 2, 23, 4),
(15, 175.75, 1, 24, 5),
(16, 120.00, 1, 25, 1),
(17, 95.50, 2, 26, 2),
(18, 210.00, 1, 27, 3);

SELECT id, name FROM product ORDER BY id;

SELECT MAX(id) FROM order_items;
INSERT INTO order_items (id, price_at_purchase, quantity, order_id, product_id) VALUES
(11,120.00,1,10,247),
(12,95.50,2,11,248),
(13,210.00,1,12,249),
(14,150.00,1,13,250),
(15,175.75,2,14,251),

(16,120.00,1,15,247),
(17,95.50,1,16,248),
(18,210.00,2,17,249),
(19,150.00,1,18,250),
(20,175.75,1,19,251),

(21,120.00,2,20,247),
(22,95.50,1,21,248),
(23,210.00,1,22,249),
(24,150.00,2,23,250),
(25,175.75,1,24,251),
(26,120.00,1,25,247),
(27,95.50,2,26,248),
(28,210.00,1,27,249);