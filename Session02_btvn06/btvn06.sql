CREATE DATABASE Session02_btvn06;
USE Session02_btvn06;
-- bảng người dùng
CREATE TABLE users (
	userId INT PRIMARY KEY,
    fullName VARCHAR(100) NOT NULL
);
-- bảng ví
CREATE TABLE wallets (
	walletId INT PRIMARY KEY,
    userId INT NOT NULL UNIQUE,
    balance DECIMAL(12,2) NOT NULL DEFAULT 0,
    createAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES users(userId)
);
-- bảng sô dư
CREATE TABLE transactions(
	transactionId INT PRIMARY KEY,
    walletId INT NOT NULL,
    transactionType VARCHAR(20) NOT NULL CHECK (transactionType IN ('deposit', 'withdraw', 'transfer')),
    amount DECIMAL(12,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'success', 'failed')),
	createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (walletId) REFERENCES wallets(walletId)
);
-- các lỗi người dùng nhập: 
/*
Nhập số tiền âm hoặc bằng 0
Nhập sai loại giao dịch
Nhập ID không tồn tại (vi phạm khóa ngoại)
*/





