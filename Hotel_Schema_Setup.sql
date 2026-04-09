-- Hotel Management System Schema
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    room_id INT,
    date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id INT PRIMARY KEY,
    name VARCHAR(100),
    rate DECIMAL(10,2)
);

CREATE TABLE booking_commercials (
    booking_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- Insert sample data (adjust based on your PDF data)
INSERT INTO users VALUES 
(1, 'John Doe', 'john@example.com'),
(2, 'Jane Smith', 'jane@example.com');

INSERT INTO items VALUES 
(1, 'Breakfast', 15.00),
(2, 'Lunch', 20.00),
(3, 'Dinner', 25.00);

INSERT INTO bookings VALUES 
(1, 1, 101, '2021-11-01'),
(2, 1, 102, '2021-11-15'),
(3, 2, 103, '2021-12-01');