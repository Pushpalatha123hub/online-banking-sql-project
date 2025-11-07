
--Create customers table
CREATE TABLE Customers(
      CustomerID INT IDENTITY(1,1) PRIMARY KEY,
      CustomerName VARCHAR(100) NOT NULL,
      Email VARCHAR(150) UNIQUE,
      Phone VARCHAR(20)
);
GO

--Create Accounts table
CREATE TABLE Accounts(
       AccountID INT IDENTITY(1,1)PRIMARY KEY,
       CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
       AccountNumber VARCHAR(20) UNIQUE,
       Balance DECIMAL(18,2) CHECK (Balance >=0)
);
GO

--create transactions table
CREATE TABLE Transactions(
       TransactionID INT IDENTITY(1,1)PRIMARY KEY,
       FromAccount INT FOREIGN KEY REFERENCES Accounts(AccountID),
       ToAccount INT FOREIGN KEY REFERENCES Accounts(AccountID),
       Amount DECIMAL(18,2)CHECK(Amount > 0),
       TransactionDate DATETIME DEFAULT GETDATE(),
       Description VARCHAR(255),
);
GO

--create AuditLog table
CREATE TABLE AuditLog(
       LogID INT IDENTITY(1,1) PRIMARY KEY,
       AccountID INT,
       Operation VARCHAR(20),
       Amount DECIMAL(18,2),
       LogDate DATETIME DEFAULT GETDATE()
);
GO