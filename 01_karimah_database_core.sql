-- Karimah Ebrahim Arishi — S240063382

DROP DATABASE IF EXISTS smart_clinic_db;
CREATE DATABASE smart_clinic_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE smart_clinic_db;

CREATE TABLE Person (
  person_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  gender ENUM('Female','Male') NOT NULL,
  date_of_birth DATE NOT NULL,
  phone VARCHAR(20) NOT NULL UNIQUE,
  email VARCHAR(100) UNIQUE,
  address VARCHAR(200)
);

CREATE TABLE Patient (
  patient_id INT PRIMARY KEY,
  blood_type ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-'),
  emergency_contact VARCHAR(100) NOT NULL,
  registration_date DATE NOT NULL,
  CONSTRAINT fk_patient_person FOREIGN KEY (patient_id) REFERENCES Person(person_id) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Doctor (
  doctor_id INT PRIMARY KEY,
  license_number VARCHAR(30) NOT NULL UNIQUE,
  specialization VARCHAR(80) NOT NULL,
  consultation_fee DECIMAL(8,2) NOT NULL CHECK (consultation_fee >= 0),
  CONSTRAINT fk_doctor_person FOREIGN KEY (doctor_id) REFERENCES Person(person_id) ON UPDATE CASCADE ON DELETE CASCADE
);

INSERT INTO Person VALUES
(1,'Aisha','Alharbi','Female','1998-04-12','0501000001','aisha@example.com','Riyadh'),
(2,'Noura','Alqahtani','Female','1987-09-23','0501000002','noura@example.com','Jeddah'),
(3,'Maha','Alshehri','Female','2001-01-15','0501000003','maha@example.com','Dammam'),
(4,'Sara','Alotaibi','Female','1994-06-30','0501000004','sara@example.com','Madinah'),
(5,'Lina','Alzahrani','Female','1979-11-08','0501000005','lina@example.com','Abha'),
(6,'Omar','Alamri','Male','1980-02-20','0502000001','omar.doctor@example.com','Riyadh'),
(7,'Huda','Alghamdi','Female','1985-07-11','0502000002','huda.doctor@example.com','Jeddah'),
(8,'Fahad','Almutairi','Male','1977-12-04','0502000003','fahad.doctor@example.com','Dammam'),
(9,'Reem','Alshammari','Female','1989-03-18','0502000004','reem.doctor@example.com','Madinah'),
(10,'Khalid','Alyami','Male','1982-10-25','0502000005','khalid.doctor@example.com','Abha');

INSERT INTO Patient VALUES
(1,'O+','Mariam Alharbi - 0503000001','2026-01-10'),(2,'A+','Saad Alqahtani - 0503000002','2026-01-12'),
(3,'B+','Hassan Alshehri - 0503000003','2026-02-01'),(4,'AB+','Mona Alotaibi - 0503000004','2026-02-15'),
(5,'O-','Ali Alzahrani - 0503000005','2026-03-03');

INSERT INTO Doctor VALUES
(6,'LIC-1001','Cardiology',250.00),(7,'LIC-1002','Dermatology',200.00),(8,'LIC-1003','Pediatrics',180.00),
(9,'LIC-1004','General Medicine',150.00),(10,'LIC-1005','Dentistry',220.00);

SELECT * FROM Person;
SELECT * FROM Patient;
SELECT * FROM Doctor;
