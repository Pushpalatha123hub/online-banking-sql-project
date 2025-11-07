
 --Insert sample customers
INSERT INTO Customers (CustomerName, Email, Phone)
VALUES
('John Smith', 'john@gmail.com', '9876543210'),
('Emma Brown', 'emma@gmail.com', '9123456789'),
('Ravi Kumar', 'ravi@gmail.com', '9988776655');
GO

-- Insert accounts for each customer
INSERT INTO Accounts (CustomerID, AccountNumber, Balance)
VALUES
(1, 'AC1001', 50000.00),
(2, 'AC1002', 20000.00),
(3, 'AC1003', 1500.00);
GO
     