-- Clinic Booking System Database
-- Only includes CREATE DATABASE, CREATE TABLE, and constraints as per instructions.

DROP DATABASE IF EXISTS clinic_db;
CREATE DATABASE clinic_db;
USE clinic_db;

-- =========================
-- Patients (One-to-One with medical_records, One-to-Many with appointments)
-- =========================
CREATE TABLE patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  date_of_birth DATE NOT NULL,
  email VARCHAR(255) UNIQUE,
  phone VARCHAR(20)
);

-- =========================
-- Doctors (One-to-Many with appointments, Many-to-Many with specialties)
-- =========================
CREATE TABLE doctors (
  doctor_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(20)
);

-- =========================
-- Specialties (Many-to-Many with doctors)
-- =========================
CREATE TABLE specialties (
  specialty_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

-- =========================
-- Doctor_Specialties (junction table: Many-to-Many)
-- =========================
CREATE TABLE doctor_specialties (
  doctor_id INT NOT NULL,
  specialty_id INT NOT NULL,
  PRIMARY KEY (doctor_id, specialty_id),
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
  FOREIGN KEY (specialty_id) REFERENCES specialties(specialty_id)
);

-- =========================
-- Appointments (One-to-Many: patient -> appointments, doctor -> appointments)
-- =========================
CREATE TABLE appointments (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_date DATETIME NOT NULL,
  status ENUM('Scheduled','Completed','Canceled') NOT NULL DEFAULT 'Scheduled',
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- =========================
-- Medical Records (One-to-One with patients)
-- =========================
CREATE TABLE medical_records (
  record_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL UNIQUE,
  blood_type VARCHAR(5),
  allergies VARCHAR(255),
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
