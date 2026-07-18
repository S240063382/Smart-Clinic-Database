-- Razan Mohammed Almousa — S240037489

USE smart_clinic_db;

DELIMITER $$
CREATE TRIGGER trg_prevent_doctor_double_booking
BEFORE INSERT ON Appointment
FOR EACH ROW
BEGIN
  IF EXISTS (SELECT 1 FROM Appointment a WHERE a.doctor_id = NEW.doctor_id AND a.appointment_datetime = NEW.appointment_datetime AND a.status <> 'Cancelled') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Doctor already has an appointment at this date and time';
  END IF;
END$$
DELIMITER ;

CREATE VIEW vw_appointment_summary AS
SELECT a.appointment_id, a.appointment_datetime, a.status,
       CONCAT(pp.first_name,' ',pp.last_name) AS patient_name,
       CONCAT(pd.first_name,' ',pd.last_name) AS doctor_name,
       d.specialization, a.reason
FROM Appointment a
JOIN Patient p ON p.patient_id=a.patient_id JOIN Person pp ON pp.person_id=p.patient_id
JOIN Doctor d ON d.doctor_id=a.doctor_id JOIN Person pd ON pd.person_id=d.doctor_id;

-- Q1 Basic SELECT
SELECT * FROM Appointment WHERE status='Scheduled' ORDER BY appointment_datetime;

-- Q2 JOIN
SELECT * FROM vw_appointment_summary ORDER BY appointment_datetime;

-- Q3 Nested query
SELECT DISTINCT CONCAT(pe.first_name,' ',pe.last_name) AS patient_name
FROM Person pe JOIN Patient p ON p.patient_id=pe.person_id JOIN Appointment a ON a.patient_id=p.patient_id
JOIN Payment pay ON pay.appointment_id=a.appointment_id
WHERE pay.amount > (SELECT AVG(amount) FROM Payment);

-- Q4 Aggregate/GROUP BY
SELECT d.doctor_id, CONCAT(pe.first_name,' ',pe.last_name) AS doctor_name,
       COUNT(DISTINCT a.appointment_id) AS appointment_count, COALESCE(SUM(pay.amount),0) AS total_revenue
FROM Doctor d JOIN Person pe ON pe.person_id=d.doctor_id
LEFT JOIN Appointment a ON a.doctor_id=d.doctor_id LEFT JOIN Payment pay ON pay.appointment_id=a.appointment_id
GROUP BY d.doctor_id, pe.first_name, pe.last_name ORDER BY total_revenue DESC;

-- Q5 UPDATE
UPDATE Appointment SET status='Completed' WHERE appointment_id=3;
SELECT * FROM Appointment WHERE appointment_id=3;

-- Q6 DELETE
INSERT INTO Payment (appointment_id,amount,payment_date,payment_method,payment_status,transaction_reference)
VALUES (3,50.00,'2026-07-21 12:00:00','Cash','Pending','TEMP-DELETE-01');
DELETE FROM Payment WHERE transaction_reference='TEMP-DELETE-01';
SELECT * FROM Payment WHERE transaction_reference='TEMP-DELETE-01';

-- Q7 VIEW
SELECT * FROM vw_appointment_summary;

-- Q8 Trigger test: run separately; an error is expected
-- INSERT INTO Appointment(patient_id,doctor_id,appointment_datetime,status,reason)
-- VALUES(2,6,'2026-07-20 09:00:00','Scheduled','Trigger test');

SELECT * FROM Person;
SELECT * FROM Patient;
SELECT * FROM Doctor;
SELECT * FROM Appointment;
SELECT * FROM Treatment;
SELECT * FROM Medicine;
SELECT * FROM Prescription;
SELECT * FROM Prescription_Item;
SELECT * FROM Payment;
