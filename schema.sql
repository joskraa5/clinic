CREATE DATABASE IF NOT EXISTS smart_clinic CHARACTER SET utf8mb4;
USE smart_clinic;
DROP TABLE IF EXISTS appointments, patients, doctors, specialties, users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin','doctor','receptionist','patient') NOT NULL,
  phone VARCHAR(30),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE specialties (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(80) NOT NULL UNIQUE,
  icon VARCHAR(40) DEFAULT 'bi-heart-pulse',
  description VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE doctors (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL UNIQUE,
  specialty_id INT NOT NULL,
  bio TEXT,
  fee DECIMAL(8,2) DEFAULT 0,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (specialty_id) REFERENCES specialties(id)
) ENGINE=InnoDB;

CREATE TABLE patients (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NULL UNIQUE,            -- NULL = walk-in patient created by reception
  full_name VARCHAR(100) NOT NULL,
  phone VARCHAR(30),
  dob DATE NULL,
  gender ENUM('Male','Female','Other') DEFAULT 'Other',
  medical_history TEXT,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE appointments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appt_date DATE NOT NULL,
  appt_time TIME NOT NULL,
  reason VARCHAR(255),
  status ENUM('Pending','Confirmed','Completed','Cancelled') DEFAULT 'Pending',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY slot (doctor_id, appt_date, appt_time),
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctors(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ===== Sample data (every account's password: password123) =====
INSERT INTO specialties (name,icon,description) VALUES
('Cardiology','bi-heart-pulse','Heart and blood-vessel care'),
('Pediatrics','bi-emoji-smile','Health care for infants and children'),
('Dermatology','bi-droplet','Skin, hair and nail conditions'),
('Orthopedics','bi-bandaid','Bones, joints and muscles'),
('Neurology','bi-activity','Brain and nervous system'),
('General Medicine','bi-clipboard2-pulse','Everyday check-ups and primary care');

INSERT INTO users (name,email,password,role,phone) VALUES
('System Admin','admin@clinic.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','admin','0100000001'),
('Dr. Amira Hassan','amira@clinic.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','doctor','0100000002'),
('Dr. Omar Khalid','omar@clinic.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','doctor','0100000003'),
('Dr. Layla Nasser','layla@clinic.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','doctor','0100000004'),
('Dr. Yusuf Ali','yusuf@clinic.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','doctor','0100000005'),
('Sara Reception','reception@clinic.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','receptionist','0100000006'),
('Mona Ibrahim','mona@mail.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','patient','0100000007'),
('Khaled Saeed','khaled@mail.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','patient','0100000008'),
('Huda Farouk','huda@mail.com','$2b$12$PrdpuXP9puwjM8dVD.TO2uLlRuMbX5X12VxbBiKS3r6poUFsircGy','patient','0100000009');

INSERT INTO doctors (user_id,specialty_id,bio,fee) VALUES
(2,1,'Consultant cardiologist with 12 years of experience in preventive cardiology.',60),
(3,2,'Pediatrician focused on newborn care and childhood vaccination.',40),
(4,3,'Dermatologist treating acne, eczema and skin allergies.',50),
(5,6,'Family physician providing complete primary care for all ages.',30);

INSERT INTO patients (user_id,full_name,phone,dob,gender,medical_history) VALUES
(7,'Mona Ibrahim','0100000007','1990-04-12','Female','Mild hypertension. No known drug allergies.'),
(8,'Khaled Saeed','0100000008','1985-09-03','Male','Type 2 diabetes. Allergic to penicillin.'),
(9,'Huda Farouk','0100000009','2001-01-25','Female','Seasonal allergies.'),
(NULL,'Ahmed Mansour (walk-in)','0100000010','1978-06-30','Male','Back pain since 2023.');

INSERT INTO appointments (patient_id,doctor_id,appt_date,appt_time,reason,status,notes) VALUES
(1,1,CURDATE(),'09:00:00','Blood pressure review','Confirmed',NULL),
(2,4,CURDATE(),'10:30:00','Diabetes follow-up','Pending',NULL),
(3,3,CURDATE()+INTERVAL 1 DAY,'11:00:00','Skin rash','Pending',NULL),
(4,4,CURDATE()+INTERVAL 2 DAY,'09:30:00','Back pain check','Confirmed',NULL),
(1,2,CURDATE()-INTERVAL 5 DAY,'14:00:00','Child vaccination consult','Completed','Vaccination schedule explained.'),
(2,1,CURDATE()-INTERVAL 10 DAY,'15:00:00','Chest discomfort','Completed','ECG normal. Lifestyle advice given.'),
(3,4,CURDATE()-INTERVAL 3 DAY,'12:00:00','General check-up','Cancelled',NULL),
(1,3,CURDATE()+INTERVAL 4 DAY,'13:30:00','Acne treatment','Confirmed',NULL);
