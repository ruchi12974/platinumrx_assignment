-- creating the users table 
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(250) NOT NULL,
    phone_number VARCHAR(15) NOT NULL,
    mail_id VARCHAR(250) NOT NULL,
    billing_address VARCHAR(250) NOT NULL
);

-- inserting data into the users table 
INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES 
('U001', 'John Doe', '1234567890', 'john.doe@example.com', '123 Main St, City, State 12345'); 

-- creating the bookings table 
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY, 
    booking_date DATETIME NOT NULL, 
    room_no VARCHAR(50) NOT NULL,
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ;

-- inserting data into the bookings table
INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES 
('B001', '2024-01-01 14:00:00', 'wbu2-359-2kjhg-u25hba', 'U001');

-- creating the booking_commercials table 
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50) NOT NULL,
    bill_date DATETIME NOT NULL,
    item_id VARCHAR(50) NOT NULL,
    item_quantity DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE
);

-- inserting data into the booking_commercials table 
INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES 
('BC001', 'B001', 'BL001', '2024-01-01 15:00:00', 'I001', 2);   


-- creating the items table
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(250) NOT NULL,
    item_rate DECIMAL(12,2) NOT NULL
);

-- inserting data into the items table
INSERT INTO items (item_id, item_name, item_rate) VALUES    
('I001', 'Room Service', 50.00);