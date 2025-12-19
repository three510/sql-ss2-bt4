-- Sử dụng database
USE CompanyDB;

-- Bảng Customers (giả định / tạo sẵn)
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL
);

-- Bảng Orders với đầy đủ ràng buộc
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,              -- Khóa chính
    OrderDate DATE NOT NULL,
    CustomerID INT NOT NULL,               -- Khóa ngoại
    TotalAmount DECIMAL(10,2) NOT NULL
        CHECK (TotalAmount >= 0),           -- Ràng buộc CHECK

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

-- Dữ liệu mẫu
INSERT INTO Customers (CustomerID, CustomerName)
VALUES
    (1, 'Nguyễn Văn A'),
    (2, 'Nguyễn Văn B');

INSERT INTO Orders (OrderID, OrderDate, CustomerID, TotalAmount)
VALUES
    (101, '2025-12-15', 1, 500000),
    (102, '2025-12-16', 2, 1200000);

-- Kiểm tra dữ liệu
SELECT * FROM Customers;
SELECT * FROM Orders;