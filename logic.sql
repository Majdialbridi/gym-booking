CREATE FUNCTION seats_left(p_session INT) RETURNS INT READS SQL DATA
RETURN (SELECT capacity FROM session WHERE session_id=p_session)
     - (SELECT COUNT(*) FROM booking WHERE session_id=p_session AND status='booked');
$$
CREATE PROCEDURE check_bookable(IN p_session INT)
BEGIN
  DECLARE v_cap, v_taken INT; DECLARE v_start DATETIME;
  SELECT capacity,start_time INTO v_cap,v_start FROM session WHERE session_id=p_session FOR UPDATE;
  SELECT COUNT(*) INTO v_taken FROM booking WHERE session_id=p_session AND status='booked';
  IF v_start<=NOW() THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Session has already started'; END IF;
  IF v_taken>=v_cap THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Session is full'; END IF;
END$$
CREATE TRIGGER booking_bi BEFORE INSERT ON booking FOR EACH ROW
BEGIN IF NEW.status='booked' THEN CALL check_bookable(NEW.session_id); END IF; END$$
CREATE TRIGGER booking_bu BEFORE UPDATE ON booking FOR EACH ROW
BEGIN IF NEW.status='booked' AND OLD.status<>'booked' THEN CALL check_bookable(NEW.session_id); END IF; END$$
CREATE PROCEDURE book_class(IN p_member INT, IN p_session INT)
INSERT INTO booking(member_id,session_id) VALUES(p_member,p_session)
ON DUPLICATE KEY UPDATE status='booked', booked_at=NOW()
