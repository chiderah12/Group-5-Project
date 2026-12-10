# Hospital Management Database — Data Dictionary

This document defines the schema, attributes, data types, and key constraints for all 10 tables in `hospital_database`.

---

## 1. `hospitals`
Stores core details for each regional hospital, including capacity, accreditation, and emergency service availability.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `hospital_id` | `VARCHAR(10)` | `PRIMARY KEY`, `NOT NULL` | Unique hospital identifier (e.g., `H001`) |
| `hospital_name` | `VARCHAR(100)` | `UNIQUE`, `NOT NULL` | Official name of the hospital |
| `hospital_type` | `VARCHAR(50)` | `NOT NULL` | Classification (e.g., `Teaching`, `General`) |
| `address` | `VARCHAR(255)` | `NOT NULL` | Full postal address |
| `bed_count` | `INT` | `NOT NULL` | Total inpatient bed capacity |
| `accreditation_date` | `DATE` | `NULL` | Date of latest hospital accreditation |
| `emergency_service_availability` | `TINYINT(1)` | `NOT NULL` | `1` = Emergency services available, `0` = Unavailable |

---

## 2. `doctors`
Stores personal and employment details for doctors assigned to hospitals.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `doctor_id` | `VARCHAR(10)` | `PRIMARY KEY`, `NOT NULL` | Unique doctor identifier (e.g., `D001`) |
| `first_name` | `VARCHAR(50)` | `NOT NULL` | Doctor's given name |
| `last_name` | `VARCHAR(50)` | `NOT NULL` | Doctor's family name |
| `date_of_birth` | `DATE` | `NOT NULL` | Doctor's date of birth |
| `address` | `VARCHAR(255)` | `NOT NULL` | Doctor's residential address |
| `hospital_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `hospitals(hospital_id)` |

---

## 3. `patients`
Stores demographic records for registered patients and their primary assigned doctor.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `patient_id` | `VARCHAR(10)` | `PRIMARY KEY`, `NOT NULL` | Unique patient identifier (e.g., `P001`) |
| `first_name` | `VARCHAR(50)` | `NOT NULL` | Patient's given name |
| `last_name` | `VARCHAR(50)` | `NOT NULL` | Patient's family name |
| `date_of_birth` | `DATE` | `NOT NULL` | Patient's date of birth |
| `address` | `VARCHAR(255)` | `NOT NULL` | Patient's residential address |
| `doctor_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `doctors(doctor_id)` |

---

## 4. `medications`
Reference table of available medications across the hospital network.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `medication_id` | `VARCHAR(10)` | `PRIMARY KEY`, `NOT NULL` | Unique medication identifier |
| `medication_name` | `VARCHAR(100)` | `NOT NULL` | Generic or brand name of the medication |

---

## 5. `diseases`
Reference table of recognized medical conditions treated within the network.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `disease_id` | `VARCHAR(10)` | `PRIMARY KEY`, `NOT NULL` | Unique disease identifier |
| `disease_name` | `VARCHAR(100)` | `NOT NULL` | Clinical name of the disease |

---

## 6. `prescriptions`
Records medications prescribed by doctors to patients.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `prescription_id` | `VARCHAR(10)` | `PRIMARY KEY`, `NOT NULL` | Unique prescription identifier |
| `patient_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `patients(patient_id)` |
| `doctor_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `doctors(doctor_id)` |
| `medication_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `medications(medication_id)` |
| `prescription_date` | `DATE` | `NOT NULL` | Date the prescription was issued |

---

## 7. `appointments`
Tracks scheduled upcoming appointments between patients and doctors.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `appointment_id` | `VARCHAR(10)` | `PRIMARY KEY`, `NOT NULL` | Unique appointment identifier |
| `patient_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `patients(patient_id)` |
| `doctor_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `doctors(doctor_id)` |
| `appointment_datetime` | `DATETIME` | `NOT NULL` | Scheduled date and time of the appointment |

---

## 8. `lab_results`
Stores diagnostic laboratory test results associated with patients and ordering doctors.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `lab_result_id` | `VARCHAR(10)` | `PRIMARY KEY`, `NOT NULL` | Unique lab result identifier |
| `patient_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `patients(patient_id)` |
| `doctor_id` | `VARCHAR(10)` | `FOREIGN KEY`, `NOT NULL` | References `doctors(doctor_id)` |
| `test_type` | `VARCHAR(100)` | `NOT NULL` | Name or category of the laboratory test |
| `test_result` | `VARCHAR(100)` | `NOT NULL` | Recorded clinical outcome or value |
| `test_date` | `DATE` | `NOT NULL` | Date the laboratory test was conducted |

---

## 9. `doctor_disease` (Junction Table)
Resolves the many-to-many relationship between doctors and their disease specialisations.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `doctor_id` | `VARCHAR(10)` | `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL` | References `doctors(doctor_id)` |
| `disease_id` | `VARCHAR(10)` | `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL` | References `diseases(disease_id)` |

---

## 10. `disease_medication` (Junction Table)
Resolves the many-to-many relationship between diseases and associated medications.

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `disease_id` | `VARCHAR(10)` | `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL` | References `diseases(disease_id)` |
| `medication_id` | `VARCHAR(10)` | `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL` | References `medications(medication_id)` |
