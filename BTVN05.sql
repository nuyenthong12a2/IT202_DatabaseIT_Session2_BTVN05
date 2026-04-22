USE riki;


DROP TABLE IF EXISTS Transactions;
DROP TABLE IF EXISTS Wallets;


CREATE TABLE Wallets (
    walletId INT AUTO_INCREMENT,
    customerId INT NOT NULL,

    balance DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT PK_Wallet PRIMARY KEY (walletId),
  
    CONSTRAINT UQ_CustomerWallet UNIQUE (customerId),
    
    CONSTRAINT CHK_Balance_NoDebt CHECK (balance >= 0)
);


CREATE TABLE Transactions (
    transactionId INT AUTO_INCREMENT,
    walletId INT NOT NULL,
   
    transactionType VARCHAR(20) NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
  
    status VARCHAR(20) DEFAULT 'PENDING',
    transactionTime DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT PK_Transaction PRIMARY KEY (transactionId),
    
    CONSTRAINT FK_WalletTransaction FOREIGN KEY (walletId) 
        REFERENCES Wallets(walletId),
   
    CONSTRAINT CHK_Positive_Amount CHECK (amount > 0),
  
    CONSTRAINT CHK_Type_Valid CHECK (transactionType IN ('NAP', 'RUT', 'THANHTOAN'))
);