CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address VARCHAR(200)
);
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date TIMESTAMP,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO users VALUES
('21wrcxuy-67erfn','John Doe','9700000001','john.doe@example.com','Street 1, City A'),
('31abcxyz-98pqrs','Alice Smith','9700000002','alice@example.com','Street 2, City B'),
('41lmnope-77tuvw','Bob Lee','9700000003','bob@example.com','Street 3, City C');

INSERT INTO bookings VALUES
('bk-007','2021-10-10 10:00:00','rm-101','21wrcxuy-67erfn'),
('bk-008','2021-10-15 12:00:00','rm-102','31abcxyz-98pqrs'),
('bk-009','2021-11-05 09:30:00','rm-103','41lmnope-77tuvw'),
('bk-010','2021-11-20 14:00:00','rm-104','21wrcxuy-67erfn'),
('bk-011','2021-12-10 16:00:00','rm-105','31abcxyz-98pqrs'),
('bk-012','2021-12-18 18:30:00','rm-106','41lmnope-77tuvw');

INSERT INTO items VALUES
('itm-001','Tawa Paratha',18),
('itm-002','Mix Veg',89),
('itm-003','Paneer Butter Masala',150),
('itm-004','Dal Fry',70);

INSERT INTO booking_commercials VALUES
('bc-001','bk-007','bill-007','2021-10-10 12:00:00','itm-001',5),
('bc-002','bk-007','bill-007','2021-10-10 12:00:00','itm-002',2),
('bc-003','bk-008','bill-008','2021-10-15 13:00:00','itm-003',1),
('bc-004','bk-009','bill-009','2021-11-05 11:00:00','itm-001',3),
('bc-005','bk-009','bill-009','2021-11-05 11:00:00','itm-004',4),
('bc-006','bk-010','bill-010','2021-11-20 15:00:00','itm-002',6),
('bc-007','bk-011','bill-011','2021-12-10 17:00:00','itm-003',2),
('bc-008','bk-011','bill-011','2021-12-10 17:00:00','itm-004',1),
('bc-009','bk-012','bill-012','2021-12-18 19:00:00','itm-001',7);

UPDATE booking_commercials
SET item_quantity = 50
WHERE id = 'bc-001';



