USE RikkeiClinicDB;

/*
Việc bệnh nhân bị “mất tích” khỏi danh sách nội trú vi phạm tính chất Atomicity trong ACID.
Vì quá trình chuyển giường phải được thực hiện toàn bộ giải phóng giường cũ và gán giường mới
Nếu chỉ thực hiện một nửa thì dữ liệu sẽ không còn nhất quán.
*/

DELIMITER //

CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
-- Thao tắc 1: Giải phóng giường cũ
UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;

-- Thao tắc 2: Gắn giường mới
UPDATE Beds SET patient_id = p_patient_id WHERE bed_id = p_new_bed_id;
END //

DELIMITER ;


DROP PROCEDURE TransferBed;


DELIMITER //

CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)

BEGIN
    START TRANSACTION;

    UPDATE Beds
    SET patient_id = NULL
    WHERE patient_id = p_patient_id;

	ROLLBACK;

	UPDATE Beds
	SET patient_id = p_patient_id
	WHERE bed_id = p_new_bed_id;

	COMMIT;
END //

DELIMITER ;