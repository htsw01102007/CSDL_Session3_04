-- 1. Cầu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY AUTO_INCREMENT,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20), -- 'Completed', 'Cancel', 'Pending'
-- Giải pháp Soft Delete thường yêu cầu thêm cột này:
IsDeleted BIT DEFAULT 0
);
-- 2. Dữ liệu thực tế: Hôn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyên Văn A', '2023-01-10', 50000,'Completed'),
('Khách hàng văng lai', '2023-02-15', 1200000, 'Cancel') -- "Rác" cần xử lý
('Trần Thị B', '2023-05-20', 30000,'Cancel') -- "Rác" cần xử lý
('Lê Văn C', '2024-01-05', 850000, 'Completed');
-- 3. Vẫn đề truy vẫn chậm:
-- Mỗi khi tìm đơn hàng "Sông", hệ thông vẫn quết qua đống đơn "Hủy"

SELECT * FROM ORDERS WHERE IsDeleted = 0;


SELECT * FROM ORDERS WHERE Status = 'Canceled';