ALTER TABLE USERS ADD COLUMN Phone_new VARCHAR(15);
UPDATE USERS 
SET Phone_new = LPAD(CAST(Phone AS CHAR), 10, '0') 
WHERE Phone_new IS NULL;
CREATE TRIGGER sync_phone_before_insert
BEFORE INSERT ON USERS
FOR EACH ROW
SET NEW.Phone_new = LPAD(CAST(NEW.Phone AS CHAR), 10, '0');
BEGIN;
-- Xóa cột cũ (đã hỏng dữ liệu)
ALTER TABLE USERS DROP COLUMN Phone;
-- Đổi tên cột mới thành cột chính thức
ALTER TABLE USERS RENAME COLUMN Phone_new TO Phone;
COMMIT;