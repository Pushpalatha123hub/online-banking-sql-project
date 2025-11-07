--  Create a procedure to safely transfer money
CREATE PROCEDURE TransferMoney
    @FromAccount INT,
    @ToAccount INT,
    @Amount DECIMAL(18,2)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRANSACTION;

    DECLARE @FromBalance DECIMAL(18,2);
    SELECT @FromBalance = Balance FROM Accounts WHERE AccountID = @FromAccount;

    -- Check if enough money
    IF @FromBalance < @Amount
    BEGIN
        RAISERROR('Insufficient balance.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- Debit sender
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = @FromAccount;

    -- Credit receiver
    UPDATE Accounts
    SET Balance = Balance + @Amount
    WHERE AccountID = @ToAccount;

    -- Record in Transactions table
    INSERT INTO Transactions (FromAccount, ToAccount, Amount, Description)
    VALUES (@FromAccount, @ToAccount, @Amount, 'Fund Transfer');

    COMMIT TRANSACTION;
END;
GO