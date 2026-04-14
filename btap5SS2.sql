/*
1. Kịch bản rủi ro (input sai)
(1) Một user tạo nhiều ví
-> Vi phạm rule: “mỗi khách hàng chỉ có 1 ví”
(2) Số dư âm
->Ví dụ:
Rút 500k khi chỉ có 100k
(3) Giao dịch số tiền âm hoặc = 0
->Hack logic:
Amount = -100000
Amount = 0
(4) Giao dịch không thuộc ví hợp lệ
-> WalletID không tồn tại
(5) Không nhập trạng thái hoặc loại giao dịch
-> Dữ liệu rác:
Không biết là nạp / rút / thanh toán
Không biết thành công hay thất bại
*/

-- Giả sử đã có bảng Customers
-- CREATE TABLE Customers (CustomerID INT PRIMARY KEY);
CREATE TABLE Wallets (
    WalletID INT AUTO_INCREMENT PRIMARY KEY,                      
    CustomerID INT NOT NULL UNIQUE,                               
    Balance DECIMAL(15,2) NOT NULL DEFAULT 0,                     
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,                

    CONSTRAINT FK_Wallets_Customers
        FOREIGN KEY (CustomerID)                                  
        REFERENCES Customers(CustomerID)
        ON DELETE CASCADE,

    CONSTRAINT CHK_Wallets_Balance
        CHECK (Balance >= 0)                                    
);
CREATE TABLE Transactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,                 
    WalletID INT NOT NULL,                                        
    TransactionType VARCHAR(20) NOT NULL,                       
    Amount DECIMAL(15,2) NOT NULL,                               
    Status VARCHAR(20) NOT NULL DEFAULT 'PENDING',               
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,               

    CONSTRAINT FK_Transactions_Wallets
        FOREIGN KEY (WalletID)                                   
        REFERENCES Wallets(WalletID)
        ON DELETE CASCADE,

    CONSTRAINT CHK_Transactions_Amount
        CHECK (Amount > 0),                                       

    CONSTRAINT CHK_Transactions_Type
        CHECK (TransactionType IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')), 

    CONSTRAINT CHK_Transactions_Status
        CHECK (Status IN ('PENDING', 'SUCCESS', 'FAILED'))        
);