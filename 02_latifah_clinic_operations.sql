-- Latifah Abdulaziz Alhadid — S240024484

USE smart_clinic_db;

CREATE TABLE Appointment (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_datetime DATETIME NOT NULL,
  status ENUM('Scheduled','Completed','Cancelled') NOT NULL DEFAULT 'Scheduled',
  reason VARCHAR(200) NOT NULL,
  CONSTRAINT uq_doctor_slot UNIQUE (doctor_id, appointment_datetime),
  CONSTRAINT fk_appointment_patient FOREIGN KEY (patient_id) REFERENCES Patient(patient_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_appointment_doctor FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Treatment (
  treatment_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL,
  diagnosis VARCHAR(200) NOT NULL,
  procedure_name VARCHAR(150) NOT NULL,
  treatment_notes TEXT,
  treatment_cost DECIMAL(10,2) NOT NULL CHECK (treatment_cost >= 0),
  CONSTRAINT fk_treatment_appointment FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Payment (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
  payment_date DATETIME NOT NULL,
  payment_method ENUM('Cash','Card','Insurance') NOT NULL,
  payment_status ENUM('Paid','Pending','Refunded') NOT NULL DEFAULT 'Paid',
  transaction_reference VARCHAR(50) UNIQUE,
  CONSTRAINT fk_payment_appointment FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id) ON UPDATE CASCADE ON DELETE RESTRICT
);

INSERT INTO Appointment VALUES
(1,1,6,'2026-07-20 09:00:00','Completed','Chest discomfort'),
(2,2,7,'2026-07-20 10:00:00','Completed','Skin rash'),
(3,3,9,'2026-07-21 11:00:00','Scheduled','Persistent headache'),
(4,4,10,'2026-07-22 13:00:00','Scheduled','Tooth pain'),
(5,5,6,'2026-07-23 09:30:00','Completed','Blood pressure follow-up'),
(6,1,9,'2026-07-24 15:00:00','Cancelled','Annual check-up');

INSERT INTO Treatment VALUES
(1,1,'Mild hypertension','ECG and consultation','Reduce sodium and monitor pressure',350.00),
(2,2,'Allergic dermatitis','Skin examination','Avoid allergen and use prescribed cream',220.00),
(3,3,'Tension headache','General examination','Hydration and rest recommended',160.00),
(4,4,'Dental caries','Dental examination','Filling scheduled',300.00),
(5,5,'Controlled hypertension','Follow-up consultation','Continue treatment plan',250.00);

INSERT INTO Payment VALUES
(1,1,600.00,'2026-07-20 09:45:00','Card','Paid','TXN-1001'),(2,2,420.00,'2026-07-20 10:40:00','Cash','Paid','TXN-1002'),
(3,3,310.00,'2026-07-21 11:30:00','Insurance','Pending','TXN-1003'),(4,4,520.00,'2026-07-22 13:30:00','Card','Paid','TXN-1004'),
(5,5,500.00,'2026-07-23 10:00:00','Insurance','Paid','TXN-1005');

SELECT * FROM Appointment;
SELECT * FROM Treatment;
SELECT * FROM Payment;
