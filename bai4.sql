
use product; 
CREATE TABLE ORDERS (
    OrderID INT  PRIMARY KEY,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    IsDeleted BIT DEFAULT 0
);

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
(N'Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
(N'Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), -- "Rác" cần xử lý
(N'Trần Thị B', '2023-05-20', 300000, 'Canceled'),           -- "Rác" cần xử lý
(N'Lê Văn C', '2024-01-05', 850000, 'Completed');

SELECT * FROM ORDERS 
WHERE Status = 'Completed'
  AND IsDeleted = 0;

-- FIX: thêm filter Status để đúng mục tiêu------ tham khảo 
CREATE VIEW VW_Sales_Active_Orders AS
SELECT OrderID, CustomerName, OrderDate, TotalAmount, Status
FROM ORDERS
WHERE IsDeleted = 0
  AND Status = 'Completed';

-- FIX: thêm điều kiện để tận dụng Filtered Index
SELECT * 
FROM ORDERS 
WHERE Status = 'Completed'
  AND IsDeleted = 0;

/*
1. Phân tích & Đề xuất
Giải pháp 1: Sử dụng View (Bảng ảo) 
Thay vì bắt ứng dụng bán hàng truy vấn trực tiếp vào bảng ORDERS đầy rác, ta tạo một "mặt nạ" 
chỉ hiển thị các đơn hàng chưa xóa.

Giải pháp 2: Filtered Index (Chỉ mục có điều kiện)  -- tham khảo
Đây là giải pháp về hiệu suất. Ta tạo một bộ mục lục chỉ đánh dấu vị trí của các đơn hàng thành công.
*/