-- ================================
-- USERS
-- ================================
CREATE TABLE Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    UserName VARCHAR(255) NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE
);

-- ================================
-- WALLETS
-- ================================
CREATE TABLE Wallets (
    WalletID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL UNIQUE,
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (Balance >= 0),
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_wallet_user
    FOREIGN KEY (UserID)
    REFERENCES Users(UserID)
    ON DELETE CASCADE
);

-- ================================
-- TRANSACTIONS
-- ================================
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    WalletID INT NOT NULL,
    
    Type VARCHAR(20) NOT NULL CHECK (
        Type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')
    ),
    
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount > 0),
    
    Status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (
        Status IN ('PENDING', 'SUCCESS', 'FAILED')
    ),
    
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transaction_wallet
    FOREIGN KEY (WalletID)
    REFERENCES Wallets(WalletID)
    ON DELETE CASCADE
);