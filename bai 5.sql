create database carts_MAGEMNET;
use carts_MAGEMNET;
-- 1. Cấu trúc bảng giỏ hàng (Tạm thời)
CREATE TABLE CART_ITEMS (
    CartItemID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT, -- ID của người mua hàng
    ProductID INT, -- ID sản phẩm
    Quantity INT, -- Số lượng
    AddedDate DATETIME DEFAULT(current_date)
);
-- giải thích 
-- 1: thêm 1 lốc sữa vào giỏ bằng insert phần thời gian có default nên không cần phải thêm vàog
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity) 
VALUES (1, 101, 1);
-- 2: mở ứng dụng lên xem trong giỏ đang có những mặt hàng gì em sử dụng select để hiển thị 
-- và ràng buộc là lấy ra tất cả các món đồ đang nằm trong giỏ của người dùng số 1
SELECT ProductID, Quantity, AddedDate 
FROM CART_ITEMS 
WHERE UserID = 1;
-- 3: đổi số lượng sữa từ 1 lốc lên 5 lốc phải chỉ định rõ là cập nhật giỏ của người dùng số 1 
-- và đúng cái sản phẩm số 101 nếu thiếu where toàn bộ bảng sẽ bị đổi thành 5
UPDATE CART_ITEMS 
SET Quantity = 5 
WHERE UserID = 1 AND ProductID = 101;
-- 4: xóa lốc sữa khỏi giỏ hàng vì đổi ý dùng where để nhắm chính xác vào món đồ của người đó 
-- và tiếp theo dùng delete from để xoá
DELETE FROM CART_ITEMS 
WHERE UserID = 1 AND ProductID = 101;
-- xử lý bẫy dữ liệu
-- 1: khách hàng cố tình nhập số lượng quantity là số âm em sử dụng UPDATE đẻ thêm điều kiện cho mảng CART_ITEMS
UPDATE CART_ITEMS 
SET Quantity = -1 
WHERE UserID = 1 
  AND ProductID = 101 
  AND -1 > 0;
-- 2: khách hàng bấm Add to cart đúng mặt hàng đã có sẵn trong giỏ 
-- em sẽ dùng SELECT để dò xem ông khách này đã có lốc sữa này trong giỏ chưa
 SELECT Quantity FROM CART_ITEMS WHERE UserID = 1 AND ProductID = 101;
 -- nếu câu SELECT trên trả về kết quả rỗng tức là chưa có sẽ chạy lệnh INSERT như bình thường
-- nếu câu SELECT có trả về dữ liệu đã có sẵn trong giỏ sẽ chạy lệnh UPDATE để cộng thêm số lượng thay vì INSERT.
UPDATE CART_ITEMS 
SET Quantity = Quantity + 1 
WHERE UserID = 1 AND ProductID = 101;