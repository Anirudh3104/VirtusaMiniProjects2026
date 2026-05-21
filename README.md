Virtusa Mini Projects
A collection of three mini projects demonstrating core concepts in Java, Python, and SQL.

Project 1 — SafeLog Password Validator (Core Java)
Overview
A console-based password strength checker built for a cybersecurity firm's Employee Portal. It validates passwords against corporate security policies and gives specific feedback on what's missing.
File
PasswordValidator.java
Features

Validates passwords against three rules — minimum 8 characters, at least one uppercase letter, and at least one digit
Provides specific failure feedback instead of a generic "invalid" message (e.g. "Too short", "Missing a digit")
Keeps prompting the user in a loop until a valid password is entered
Validation logic is separated into its own method for a modular, clean structure

Concepts Demonstrated

for loop with Character.isUpperCase() and Character.isDigit() for character-level string inspection
while loop for the retry mechanism
Method decomposition — separating logic from the main program flow

How to Run
bashjavac PasswordValidator.java
java PasswordValidator
Sample Output
=== SafeLog Password Validator ===
Enter a password: hello
[REJECTED] Password rejected. Please fix the following:
  - Too short (minimum 8 characters)
  - Missing an uppercase letter
  - Missing a digit

Enter a password: Hello123
[ACCEPTED] Strong password set successfully.

Project 2 — FareCalc Travel Optimizer (Core Python)
Overview
A backend fare calculation script for a ride-sharing startup called CityCab. It computes ride estimates based on distance, vehicle type, and time of day, applying surge pricing during peak hours.
File
FareCalc.py
Features

Supports three vehicle types — Economy, Premium, and SUV — stored in a dictionary with per-km rates
Applies a 1.5x surge multiplier automatically between 5 PM and 8 PM
Handles invalid vehicle types with a clear "Service Not Available" error message
Validates input ranges — distance must be between 1 and 100 km, hour must be between 0 and 23
Prints a formatted Price Receipt showing the full fare breakdown
Built using Object-Oriented Programming with a FareCalculator class

Concepts Demonstrated

Dictionary mapping for rate lookup
OOP — class, constructor (__init__), and instance methods
Input normalization using .strip().lower() so entries like suv, SUV, and  Suv  all work
Modular validation — separate methods for each rule, collected into one validate() call

How to Run
bashpython FareCalc.py
Sample Output
=====================================
     Welcome to CityCab FareCalc
=====================================
Enter distance (km)      : 12
Enter vehicle type       : SUV
Enter hour of day (0-23) : 18

=====================================
        CITYCAB - PRICE RECEIPT
=====================================
  Vehicle Type  : Suv
  Distance      : 12.0 km
  Rate          : Rs. 25 / km
  Base Fare     : Rs. 300.00
  Hour          : 18:00
  Surge Pricing : 1.5x  (Peak Hours: 5PM - 8PM)
-------------------------------------
  TOTAL ESTIMATE: Rs. 450.00
=====================================

Project 3 — Hospital Management and Patient Analytics System (SQL)
Overview
A relational database system for managing hospital operations — patients, doctors, appointments, and treatments — along with a set of analytical queries to extract insights from the data.
File
HospitalManagement.sql
Database
HospitalManagementDB
Tables
TableColumnsPatientspatient_id, name, age, genderDoctorsdoctor_id, name, specializationAppointmentsappointment_id, patient_id, doctor_id, dateTreatmentstreatment_id, patient_id, diagnosis, cost, treatment_date
Features

Enforces data integrity with NOT NULL constraints on all critical fields
gender uses ENUM('Male', 'Female', 'Other') to prevent inconsistent data entry
age is validated with a CHECK constraint to allow only realistic values (1–119)
Foreign keys maintain referential integrity between tables
Indexes on foreign key columns for faster query performance

Analytical Queries Included

List all patients and doctors
Full appointment details with patient and doctor names via JOIN
Most consulted doctors ranked by appointment count
Total revenue generated per month
Most common diagnoses by occurrence
Patient visit frequency
Doctor performance by patients handled
Top revenue-generating diagnosis
Average treatment cost
Patient distribution by gender
Doctor distribution by specialization
Patients with more than one visit

Concepts Demonstrated

DDL — CREATE TABLE with constraints (PRIMARY KEY, FOREIGN KEY, NOT NULL, CHECK, ENUM)
DML — INSERT INTO for populating data
Joins — JOIN and LEFT JOIN across multiple tables
Aggregation — COUNT, SUM, AVG with GROUP BY and ORDER BY
Filtering aggregates — HAVING clause
Date formatting — DATE_FORMAT for monthly grouping
Performance — CREATE INDEX on frequently queried columns

How to Run
Import and execute HospitalManagement.sql in any MySQL environment such as MySQL Workbench, XAMPP phpMyAdmin, or sqliteonline.com with MySQL selected.

Tech Stack
ProjectLanguage / 1)ToolSafeLog Password ValidatorJava (JDK 8+) 2)FareCalc Travel Optimizer Python 3)Hospital Management System DBMS
Author
Anirud
