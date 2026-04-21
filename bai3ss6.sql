-- Gán giá trị cho trạng thái CANCELLED là 1 và không CANCELLED là 0
-- Sau đó tính tổng số lần booking của tài khoản
-- Nếu CANCELLED thì tăng giá trị số lần hủy lên 1 
-- Nếu đặt thành công thì không tăng 
-- Dùng HAVING để lọc tài khoản đáng ngờ 

-- Triển khai kế hoạch
SELECT user_id, COUNT(booking_id) AS total_bookings, SUM(
CASE 
WHEN status = 'CANCELLED' THEN 1
ELSE 0
END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING COUNT(booking_id) >= 10 AND SUM(
CASE 
WHEN status = 'CANCELLED' THEN 1
ELSE 0
END) > 5;