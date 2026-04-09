-- creating the clinics table 

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(250) NOT NULL,
    city VARCHAR(250) NOT NULL,
    state VARCHAR(250) NOT NULL,
    country VARCHAR(250) NOT NULL
);

-- inserting data into the clinics table
INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES 
('C001', 'HealthCare Clinic', 'New York', 'NY', 'USA'); 

-- creating the customers table
CREATE TABLE customers(
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(250) NOT NULL,
    mobile VARCHAR(15) NOT NULL
);

-- inserting data into the customers table
INSERT INTO customers (uid, name, mobile) VALUES 
('U001', 'John Doe', '1234567890'); 

-- creating the clinic_sales table 
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    uid VARCHAR(50),
    amount DECIMAL(12,2) NOT NULL,
    datetime DATETIME NOT NULL,
    sales_channel VARCHAR(50) NOT NULL,
    FOREIGN KEY (cid) REFERENCES clinics(cid) ON DELETE CASCADE,
    FOREIGN KEY (uid) REFERENCES customers(uid) ON DELETE CASCADE
);

-- inserting data into the clinic_sales table
INSERT INTO clinic_sales (oid, cid, uid, amount, datetime, sales_channel) VALUES 
('O001', 'C001', 'U001', 150.00, '2024-01-01 10:00:00', 'Online');

-- creating the expenses table 
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description TEXT NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    datetime DATETIME NOT NULL,
    FOREIGN KEY (cid) REFERENCES clinics(cid) ON DELETE CASCADE
);

-- inserting data into the expenses table
INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES   
('E001', 'C001', 'Medical Supplies', 50.00, '2024-01-02 09:00:00');