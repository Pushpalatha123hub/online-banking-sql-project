--Full list of customers with their accounts and balances
SELECT 
    c.CustomerID,
    c.CustomerName,
    a.AccountNumber,
    a.Balance
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
ORDER BY c.CustomerID;

--Complete transaction history
SELECT 
    t.TransactionID,
    t.TransactionDate,
    f.AccountNumber AS FromAccount,
    toacc.AccountNumber AS ToAccount,
    t.Amount,
    t.Description
FROM Transactions t
LEFT JOIN Accounts f ON t.FromAccount = f.AccountID
LEFT JOIN Accounts toacc ON t.ToAccount = toacc.AccountID
ORDER BY t.TransactionDate DESC;

--Top 5 highest-value transactions
SELECT TOP 5
    t.TransactionID,
    f.AccountNumber AS FromAccount,
    toacc.AccountNumber AS ToAccount,
    t.Amount,
    t.Description,
    t.TransactionDate
FROM Transactions t
LEFT JOIN Accounts f ON t.FromAccount = f.AccountID
LEFT JOIN Accounts toacc ON t.ToAccount = toacc.AccountID
ORDER BY t.Amount DESC;

--Total of all account balances
SELECT 
      SUM(Balance) AS TotalBankHoldings
FROM Accounts;

--Monthly totals of transactions
SELECT 
    YEAR(TransactionDate) AS [Year],
    MONTH(TransactionDate) AS [Month],
    SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
ORDER BY [Year], [Month];


--For each customer, total money sent and received
SELECT 
    c.CustomerName,
    SUM(CASE WHEN t.FromAccount = a.AccountID THEN t.Amount ELSE 0 END) AS TotalSent,
    SUM(CASE WHEN t.ToAccount = a.AccountID THEN t.Amount ELSE 0 END) AS TotalReceived
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
LEFT JOIN Transactions t ON a.AccountID IN (t.FromAccount, t.ToAccount)
GROUP BY c.CustomerName;

--All audit log records
SELECT 
    l.LogID,
    a.AccountNumber,
    l.Operation,
    l.Amount,
    l.LogDate
FROM AuditLog l
JOIN Accounts a ON l.AccountID = a.AccountID
ORDER BY l.LogID;

--Rank customers by their current total balance
SELECT 
    c.CustomerName,
    SUM(a.Balance) AS TotalBalance
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalBalance DESC;

--Create a view combining all transaction details
CREATE VIEW TransactionReport AS
SELECT 
    t.TransactionID,
    t.TransactionDate,
    f.AccountNumber AS FromAccount,
    toacc.AccountNumber AS ToAccount,
    t.Amount,
    t.Description
FROM Transactions t
LEFT JOIN Accounts f ON t.FromAccount = f.AccountID
LEFT JOIN Accounts toacc ON t.ToAccount = toacc.AccountID;
GO

-- You can now use this anytime:
SELECT * FROM TransactionReport;
