
--  Create trigger to automatically log every transaction
CREATE TRIGGER trg_Transaction_Audit
ON Transactions
AFTER INSERT
AS
BEGIN
    INSERT INTO AuditLog (AccountID, Operation, Amount)
    SELECT FromAccount, 'Debit', Amount FROM inserted
    UNION ALL
    SELECT ToAccount, 'Credit', Amount FROM inserted;
END;
GO


--Transfer 5000 from John (Account 1) to Emma (Account 2)
EXEC TransferMoney @FromAccount = 1, @ToAccount = 2, @Amount = 5000;
GO

--  See updated balances after transfer
SELECT 
    a.AccountID,
    a.AccountNumber,
    c.CustomerName,
    a.Balance
FROM Accounts a
JOIN Customers c ON a.CustomerID = c.CustomerID;
GO


--See all transactions recorded
SELECT * FROM Transactions;
GO

SELECT * FROM Customers;
GO

SELECT * FROM AuditLog;
Go


EXEC TransferMoney @FromAccount = 3, @ToAccount = 2, @Amount = 5000;
GO

EXEC TransferMoney @FromAccount = 3, @ToAccount = 2, @Amount = 2000;
GO

 --Verify balances did not change
SELECT 
    a.AccountID,
    a.AccountNumber,
    c.CustomerName,
    a.Balance
FROM Accounts a
JOIN Customers c ON a.CustomerID = c.CustomerID;
GO
