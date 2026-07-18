-- Sultanah Yousef Alsubhi — S240031624

USE smart_clinic_db;

CREATE TABLE Medicine (
  medicine_id INT AUTO_INCREMENT PRIMARY KEY,
  medicine_name VARCHAR(100) NOT NULL UNIQUE,
  dosage_form VARCHAR(50) NOT NULL,
  unit_price DECIMAL(8,2) NOT NULL CHECK (unit_price >= 0),
  stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
  expiry_date DATE NOT NULL
);

CREATE TABLE Prescription (
  prescription_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL UNIQUE,
  prescription_date DATE NOT NULL,
  notes VARCHAR(250),
  CONSTRAINT fk_prescription_appointment FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Prescription_Item (
  prescription_id INT NOT NULL,
  medicine_id INT NOT NULL,
  dosage VARCHAR(80) NOT NULL,
  frequency VARCHAR(80) NOT NULL,
  duration_days INT NOT NULL CHECK (duration_days > 0),
  quantity INT NOT NULL CHECK (quantity > 0),
  PRIMARY KEY (prescription_id, medicine_id),
  CONSTRAINT fk_item_prescription FOREIGN KEY (prescription_id) REFERENCES Prescription(prescription_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_item_medicine FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id) ON UPDATE CASCADE ON DELETE RESTRICT
);

INSERT INTO Medicine VALUES
(1,'Amlodipine 5mg','Tablet',1.50,200,'2027-12-31'),(2,'Hydrocortisone 1%','Cream',18.00,45,'2027-06-30'),
(3,'Paracetamol 500mg','Tablet',0.50,500,'2028-01-31'),(4,'Amoxicillin 500mg','Capsule',1.20,150,'2027-09-30'),
(5,'Ibuprofen 400mg','Tablet',0.80,250,'2027-11-30');

INSERT INTO Prescription VALUES
(1,1,'2026-07-20','Monitor blood pressure daily'),(2,2,'2026-07-20','Apply only to affected area'),
(3,3,'2026-07-21','Take after food'),(4,4,'2026-07-22','Complete the full course'),(5,5,'2026-07-23','Continue regular medication');

INSERT INTO Prescription_Item VALUES
(1,1,'5 mg','Once daily',30,30),(2,2,'Thin layer','Twice daily',7,1),(3,3,'500 mg','Every 8 hours as needed',5,15),
(4,4,'500 mg','Every 8 hours',7,21),(4,5,'400 mg','Twice daily as needed',3,6),(5,1,'5 mg','Once daily',30,30);

SELECT * FROM Medicine;
SELECT * FROM Prescription;
SELECT * FROM Prescription_Item;
