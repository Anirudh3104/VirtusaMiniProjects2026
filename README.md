# Virtusa Mini Projects

A collection of three mini projects demonstrating core concepts in Java, Python, and SQL.

---

## Project 1 — SafeLog Password Validator (Core Java)

### Overview
A console-based password strength checker built for a cybersecurity firm's Employee Portal. It validates passwords against corporate security policies and gives specific feedback on what's missing.

### File
`PasswordValidator.java`

### Features
- Validates passwords against three rules — minimum 8 characters, at least one uppercase letter, and at least one digit
- Provides specific failure feedback instead of a generic "invalid" message (e.g. "Too short", "Missing a digit")
- Keeps prompting the user in a loop until a valid password is entered
- Validation logic is separated into its own method for a modular, clean structure

### Concepts Demonstrated
- `for` loop with `Character.isUpperCase()` and `Character.isDigit()` for character-level string inspection
- `while` loop for the retry mechanism
- Method decomposition — separating logic from the main program flow

### How to Run
```bash
javac PasswordValidator.java
java PasswordValidator
```

### Sample Output
```
=== SafeLog Password Validator ===
Enter a password: hello
[REJECTED] Password rejected. Please fix the following:
  - Too short (minimum 8 characters)
  - Missing an uppercase letter
  - Missing a digit

Enter a password: Hello123
[ACCEPTED] Strong password set successfully.
```

---

## Project 2 — FareCalc Travel Optimizer (Core Python)

### Overview
A backend fare calculation script for a ride-sharing startup called CityCab. It computes ride estimates based on distance, vehicle type, and time of day, applying surge pricing during peak hours.

### File
`FareCalc.py`

### Features
- Supports three vehicle types — Economy, Premium, and SUV — stored in a dictionary with per-km rates
- Applies a 1.5x surge multiplier automatically between 5 PM and 8 PM
- Handles invalid vehicle types with a clear "Service Not Available" error message
- Validates input ranges — distance must be between 1 and 100 km, hour must be between 0 and 23
- Prints a formatted Price Receipt showing the full fare breakdown
- Built using Object-Oriented Programming with a `FareCalculator` class

### Concepts Demonstrated
- Dictionary mapping for rate lookup
- OOP — class, constructor (`__init__`), and instance methods
- Input normalization using `.strip().lower()` so entries like `suv`, `SUV`, and `  Suv  ` all work
- Modular validation — separate methods for each rule, collected into one `validate()` call

### How to Run
```bash
python FareCalc.py
```

### Sample Output
```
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
```

---

## Project 3 — Hospital Management and Patient Analytics System (SQL)

### Overview
A relational database system for managing hospital operations — patients, doctors, appointments, and treatments — along with a set of analytical queries to extract insights from the data.

### File
`HospitalManagement.sql`

### Database
`HospitalManagementDB`

### Tables

| Table | Columns |
|---|---|
| Patients | patient_id, name, age, gender |
| Doctors | doctor_id, name, specialization |
| Appointments | appointment_id, patient_id, doctor_id, date |
| Treatments | treatment_id, patient_id, diagnosis, cost, treatment_date |

### Features
- Enforces data integrity with `NOT NULL` constraints on all critical fields
- `gender` uses `ENUM('Male', 'Female', 'Other')` to prevent inconsistent data entry
- `age` is validated with a `CHECK` constraint to allow only realistic values (1–119)
- Foreign keys maintain referential integrity between tables
- Indexes on foreign key columns for faster query performance

### Analytical Queries Included

1. List all patients and doctors
2. Full appointment details with patient and doctor names via JOIN
3. Most consulted doctors ranked by appointment count
4. Total revenue generated per month
5. Most common diagnoses by occurrence
6. Patient visit frequency
7. Doctor performance by patients handled
8. Top revenue-generating diagnosis
9. Average treatment cost
10. Patient distribution by gender
11. Doctor distribution by specialization
12. Patients with more than one visit

### Concepts Demonstrated
- DDL — `CREATE TABLE` with constraints (`PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `CHECK`, `ENUM`)
- DML — `INSERT INTO` for populating data
- Joins — `JOIN` and `LEFT JOIN` across multiple tables
- Aggregation — `COUNT`, `SUM`, `AVG` with `GROUP BY` and `ORDER BY`
- Filtering aggregates — `HAVING` clause
- Date formatting — `DATE_FORMAT` for monthly grouping
- Performance — `CREATE INDEX` on frequently queried columns

### How to Run
Import and execute `HospitalManagement.sql` in any MySQL environment such as MySQL Workbench, XAMPP phpMyAdmin, or [sqliteonline.com](https://sqliteonline.com) with MySQL selected.

---

## Tech Stack

| Project | Language / Tool |
|---|---|
| SafeLog Password Validator | Java (JDK 8+) |
| FareCalc Travel Optimizer | Python 3 |
| Hospital Management System | MySQL |

## Author
Anirud
