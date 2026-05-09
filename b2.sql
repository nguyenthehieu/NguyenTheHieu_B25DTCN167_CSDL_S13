-- Phân tích
-- Câu lệnh UPDATE để tái hiện lỗi
-- UPDATE appointments
-- SET status = 'Completed'
-- WHERE appointment_id = 104;
-- Trigger cũ đang kiểm tra NEW.status = 'Completed', nên khi bạn cập nhật từ Pending sang Completed, điều kiện bị kích hoạt và chặn luôn thao tác hợp lệ này

DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' AND NEW.status <> OLD.status 
    THEN SIGNAL SQLSTATE '45000'
	SET MESSAGE_TEXT = 'Loi: Khong duoc phep thay doi trang thai cua lich kham da Completed';
    END IF;
END //
DELIMITER ;