
#Hospital Management & Patient Analytics
CREATE DATABASE HospitalManagementDB;

USE HospitalManagementDB;

--   TABLE CREATION
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL CHECK (age > 0 AND age < 120),
    gender ENUM('Male', 'Female', 'Other') NOT NULL
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL
);

CREATE TABLE Appointments (
    appointment_id INT  PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    date DATE NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES Doctors(doctor_id)
);

CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    diagnosis VARCHAR(200) NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    treatment_date DATE NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

--   INDEXES (for query performance)

CREATE INDEX idx_patient_id ON Appointments(patient_id);
CREATE INDEX idx_doctor_id  ON Appointments(doctor_id);
CREATE INDEX idx_treatment_patient ON Treatments(patient_id);

--   INSERT DATA
INSERT INTO Patients (name, age, gender) VALUES
('Rajesh', 25, 'Male'),
('Anjali', 30, 'Female'),
('Kiran',  40, 'Male'),
('Sneha',  28, 'Female'),
('Amit',   35, 'Male');

INSERT INTO Doctors (name, specialization) VALUES
('Dr. Sharma', 'Cardiology'),
('Dr. Reddy',  'Neurology'),
('Dr. Priya',  'Dermatology'),
('Dr. Khan',   'Orthopedics');

INSERT INTO Appointments (patient_id, doctor_id, date) VALUES
(1, 1, '2026-01-10'),
(2, 2, '2026-01-15'),
(1, 3, '2026-02-05'),
(3, 1, '2026-02-18'),
(4, 4, '2026-03-12'),
(5, 1, '2026-03-20'),
(2, 2, '2026-04-01');

INSERT INTO Treatments (patient_id, diagnosis, cost, treatment_date) VALUES
(1, 'Heart Checkup',              5000,  '2026-01-10'),
(2, 'Migraine',                   3000,  '2026-01-15'),
(1, 'Skin Allergy',               2000,  '2026-02-05'),
(3, 'Heart Surgery Consultation', 10000, '2026-02-18'),
(4, 'Bone Fracture',              7000,  '2026-03-12'),
(5, 'Heart Test',                 4000,  '2026-03-20'),
(2, 'Neurological Examination',   6000,  '2026-04-01');

--   QUERIES & ANALYTICS

-- 1. All Patients
SELECT * FROM Patients;

-- 2. All Doctors
SELECT * FROM Doctors;

-- 3. Full Appointment Details (with patient and doctor info)
SELECT
    a.appointment_id,
    p.name AS patient_name,
    d.name AS doctor_name,
    d.specialization,
    a.date
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors  d ON a.doctor_id  = d.doctor_id;

-- 4. Most Consulted Doctors
SELECT
    d.doctor_id,
    d.name  AS doctor_name,
    d.specialization,
    COUNT(a.appointment_id) AS total_consultations
FROM Doctors d
JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name, d.specialization
ORDER BY total_consultations DESC;

-- 5. Total Revenue Per Month
SELECT
    DATE_FORMAT(treatment_date, '%Y-%m') AS month,
    SUM(cost) AS total_revenue
FROM Treatments
GROUP BY month
ORDER BY month;

-- 6. Most Common Diagnoses
SELECT
    diagnosis,
    COUNT(*) AS occurrence_count
FROM Treatments
GROUP BY diagnosis
ORDER BY occurrence_count DESC;

-- 7. Patient Visit Frequency
SELECT
    p.patient_id,
    p.name AS patient_name,
    COUNT(a.appointment_id) AS total_visits
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.name
ORDER BY total_visits DESC;

-- 8. Doctor Performance (patients handled)
SELECT
    d.doctor_id,
    d.name AS doctor_name,
    d.specialization,
    COUNT(a.appointment_id) AS patients_handled
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name, d.specialization
ORDER BY patients_handled DESC;

-- 9. Top Revenue-Generating Diagnosis
SELECT
    diagnosis,
    SUM(cost) AS total_revenue
FROM Treatments
GROUP BY diagnosis
ORDER BY total_revenue DESC
LIMIT 1;

-- 10. Average Treatment Cost
SELECT
    AVG(cost) AS average_treatment_cost
FROM Treatments;

-- 11. Patient Count by Gender
SELECT
    gender,
    COUNT(*) AS total_patients
FROM Patients
GROUP BY gender;

-- 12. Doctor Count by Specialization
SELECT
    specialization,
    COUNT(*) AS total_doctors
FROM Doctors
GROUP BY specialization;

-- 13. Patients with More Than One Visit
SELECT
    p.name,
    COUNT(a.appointment_id) AS visit_count
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
GROUP BY p.name
HAVING visit_count > 1;