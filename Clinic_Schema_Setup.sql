-- Clinic Management System Schema
CREATE TABLE clinic_sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    sales_channel VARCHAR(50),
    amount DECIMAL(10,2)
);

CREATE TABLE expenses (
    expense_id INT PRIMARY KEY,
    expense_date DATE,
    category VARCHAR(50),
    amount DECIMAL(10,2)
);

-- Insert sample data
INSERT INTO clinic_sales VALUES 
(1, '2021-11-01', 'Online', 5000),
(2, '2021-11-02', 'Walk-in', 3000),
(3, '2021-12-01', 'Online', 6000);

INSERT INTO expenses VALUES 
(1, '2021-11-01', 'Staff', 2000),
(2, '2021-11-02', 'Supplies', 1500),
(3, '2021-12-01', 'Rent', 2500);