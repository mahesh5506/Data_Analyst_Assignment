CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime TIMESTAMP,
    sales_channel VARCHAR(50)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(100),
    amount DECIMAL(10,2),
    datetime TIMESTAMP
);

INSERT INTO clinics VALUES
('cnc-001','HealthCare Plus','Hyderabad','Telangana','India'),
('cnc-002','City Clinic','Vijayawada','Andhra Pradesh','India'),
('cnc-003','Wellness Center','Bangalore','Karnataka','India'),
('cnc-004','LifeCare Clinic','Hyderabad','Telangana','India');

INSERT INTO customer VALUES
('u1','Rahul','9000000001'),
('u2','Sneha','9000000002'),
('u3','Arjun','9000000003'),
('u4','Priya','9000000004'),
('u5','Kiran','9000000005');

INSERT INTO clinic_sales VALUES
('ord-001','u1','cnc-001',5000,'2021-01-10 10:00:00','online'),
('ord-002','u2','cnc-002',7000,'2021-01-15 12:00:00','offline'),
('ord-003','u3','cnc-001',8000,'2021-02-05 09:30:00','online'),
('ord-004','u4','cnc-003',6000,'2021-02-20 14:00:00','offline'),
('ord-005','u5','cnc-002',9000,'2021-03-10 16:00:00','online'),
('ord-006','u1','cnc-004',7500,'2021-03-18 18:30:00','offline'),
('ord-007','u2','cnc-001',6500,'2021-04-12 11:00:00','online'),
('ord-008','u3','cnc-003',7200,'2021-04-22 15:00:00','offline'),
('ord-009','u4','cnc-002',8200,'2021-05-05 10:30:00','online'),
('ord-010','u5','cnc-004',9100,'2021-05-25 13:45:00','offline');

INSERT INTO expenses VALUES
('exp-001','cnc-001','Medicines',2000,'2021-01-10 08:00:00'),
('exp-002','cnc-002','Staff Salary',3000,'2021-01-15 09:00:00'),
('exp-003','cnc-001','Equipment',2500,'2021-02-05 07:30:00'),
('exp-004','cnc-003','Rent',2000,'2021-02-20 10:00:00'),
('exp-005','cnc-002','Supplies',3500,'2021-03-10 12:00:00'),
('exp-006','cnc-004','Maintenance',3000,'2021-03-18 14:00:00'),
('exp-007','cnc-001','Electricity',1500,'2021-04-12 09:00:00'),
('exp-008','cnc-003','Cleaning',1800,'2021-04-22 11:00:00'),
('exp-009','cnc-002','Staff Salary',4000,'2021-05-05 08:30:00'),
('exp-010','cnc-004','Medicines',3500,'2021-05-25 10:00:00');