# Collaborative Coding Project: Group 5
# Hospital Management Database

Link to GitHub Repository: https://github.com/chiderah12/Group-5-Project.git

## Project Overview
This project is Group 5's submission for the HPDM172 Computational Skills for Health and Life Sciences module.

The project aimed to design and implement a relational hospital management database using MySQL, and curated the journey on GitHub. The database was created to model real-world regional-hospital records by storing and managing information relating to hospitals, doctors, patients, medications, prescriptions, diseases, appointments and laboratory results.

The completed database supports a range of analytical and management tasks through SQL queries that retrieve, update, and analyse healthcare data.

---

### Project Objectives
The main objectives of this task were:
- Design a relational database for healthcare data management
- Create a logical database structure using appropriate entities and relationships
- Implement the database in MySQL
- Develop SQL queries to support operational and analytical tasks
- Produce an Entity Relationship Diagram (ERD) that accurately represents the database structure
- Document the collaborative coding aspect using GitHub

---

## Contributions
As part of our collaborative coding project, we each took on individual roles to ensure the smooth completion of the project. By distributing tasks across the team, we were able to approach the project in a structured and efficient manner, from database design through to query development and testing. 

To protect individual privacy, team members were anonymised throughout the project documentation. The table below provides a reference linking each anonymised team member to their corresponding University Student ID.

| Reference | Student ID |
|---------|------------------|
| Student1 | 760088194 |
| Student2 | 760088897 | 
| Student3 | 760023556 | 
| Student4 | 730099611 | 
| Student5 | 760074934 | 

The following section provides an overview of each member's contributions and the work they completed throughout the project.

| Name(s) | Responsibilities |
|---------|------------------|
| Student1 | Create group repository |
| Student1, Student2, Student3 | Develop MySQL queries |
| Student3 | Manage database setup on SQL |
| Student4 | Documentation: Meeting minutes, agendas, action plan |
| Student4 | Generate datasets |
| Student1, Student4, Student5 | Create README file |
| Student2, Student3, Student5 | Create pseudocode |
| Student5 | Create ERD | 

---

## Repository Structure and Usage
The repository has been organised to separate project documentation, datasets, database scripts, and supporting materials. 

### GitHub Repository
Included in Group 5's Repository;
- Team Portfolio: meeting minutes, agendas, action plan
- Planning documents
- CSV dataset tables
- MySQL database
- SQL queries
- AI declaration

The key files and folders are outlined below:

| Folder/File | Description |
|---------|------------------|
| README.md | Project documentation, including database design, contributions, and SQL query explanations |
| TeamPortfolio/agendas/ | Meeting agendas outlining discussion topics and task planning |
| TeamPortfolio/minutes/ | Meeting minutes documenting team discussions and decisions |
| Planning Docs/ERD/ | Entity Relationship Diagram and supporting database design documentation |
| Planning Docs/SQL Queries Pseudocode.md | Planning documents outlining the logic and structure of the SQL solutions |
| Planning Docs/data_dictionary.md | Complete schema reference detailing all 10 tables, data types, and key constraints |
| SQL Queries/verification_checks.sql | Standalone MySQL script to validate row counts, foreign keys, and data integrity |
| datasets/hospital_database.sql/ | MySQL script used to create and populate the hospital management database |
| datasets/CSV files/ | CSV files used to populate the database tables |
| AI Declaration/ | Student Generative AI Declaration Form submitted as part of the assessment requirements | 

### Running the Database on SQL

To recreate the database:

1. Open MySQL Workbench
2. Create a new schema called hospital_database
3. Execute the hospital_database.sql script
4. Import the CSV datasets where required
5. Run the SQL queries included in this README to reproduce the outputs and analysis generated during the project

---

## Database Structure
A well-designed database structure is essential for ensuring data consistency, reducing redundancy, and supporting efficient data retrieval. The ERD developed for this project provides a visual representation of the entities and relationships within the healthcare database, serving as the blueprint for its implementation and subsequent analysis.

The database consisted of the following tables;

| Table Name | Purpose |
|------------|---------|
| `hospitals` | Stores information about hospitals; including accreditation, status and capacity |
| `doctors` | Stores personal doctor information: address, DOB and ID numbers |
| `patients` | Stores personal patient information: address, DOB, ID numbers and the doctor they have been assigned to |
| `medications` | Stores ID numbers for available medication |
| `diseases` | Stores ID numbers for known diseases in these hospitals |
| `prescriptions` | Records prescription ID numbers, patient affected, doctor advised, medication prescribed and date |
| `appointments` | Stores a record of upcoming appointments within the next 3 months: appointment ID, patient, doctor and date+time of the appointment |
| `lab_results` | Stores a record of lab tests run for a specific hospital. Includes patient and doctor information, test type, result and date conducted |
| `doctor_disease` | Lists which doctor specialises in which known disease |
| `disease_medication` | Lists the medications associated with known diseases |

---

## Entity Relationship Diagram (ERD)
The ERD is the planning and design document for the hospital database. It illustrates the database tables, their attributes, primary keys, foreign keys and the relationships between different entities.

---

### How the ERD was created
1. The database was imported into MySQL Workbench 8.0.
2. The schema containing the hospital tables was selected.
3. **Database → Reverse Engineer** was used to generate the ERD from the existing database, so the diagram matches the implemented tables, keys and relationships.
4. The tables, columns and keys were reviewed, and the relationship lines were checked against the brief.
5. The tables were arranged so the relationships are easy to read, and a title and legend were added.
6. The diagram was exported as ERD_FINAL_1.pdf and saved in the repository.

---

### Relationships
Every relationship is enforced in MySQL as a foreign key constraint.

One-to-many

| One | Many | Foreign key |
|---|---|---|
| `hospitals` | `doctors` | `hospital_id` |
| `doctors` | `patients` | `doctor_id` |
| `patients` | `appointments` | `patient_id` |
| `doctors` | `appointments` | `doctor_id` |
| `patients` | `lab_results` | `patient_id` |
| `doctors` | `lab_results` | `doctor_id` |
| `patients` | `prescriptions` | `patient_id` |
| `doctors` | `prescriptions` | `doctor_id` |
| `medications` | `prescriptions` | `medication_id` |

Each doctor works at one hospital, and each patient is registered with one doctor.

Many-to-many (through junction tables)
- Doctors ↔ Diseases through `doctor_disease`.
- Diseases ↔ Medications through `disease_medication`.

A many-to-many relationship cannot be stored directly in one table. Each junction table splits it into two one-to-many relationships, using its two foreign keys together as a composite primary key.

---

### Data types and naming
- Table names are lowercase snake_case (for example `lab_results`).
- Primary keys are named `<table>_id`, and foreign keys use the same name as the key they reference.
- IDs are `VARCHAR(10)`, names and addresses are `VARCHAR`, dates are `DATE`, appointment times are `DATETIME`, bed count is `INT`, and the emergency service flag is `TINYINT(1)` (1 = available, 0 = unavailable).
- `hospital_name` is unique, and all columns are (NOT NULL) except `accreditation_date`.

---

## Pseudocode
Pseudocode is a basic version of an algorithm, using simple English statements and programming constructs. Pseudocode is not a part of programming languages but is constructed based on logical thinking.

### How to Write Pseudocode:
The following set of keywords and convention is adopted in this project:

- BEGIN: Marks the start of an algorithm.
- INPUT:Receives information or values entered by the user.
- SET: Assigns a value.
- IDENTIFY: Finds a particular record using a specified value, such as a patient ID.
- RETRIEVE: Obtains records from the database.
- WHERE: Specifies the condition that records must satisfy.
- FILTER: Selects records that meet specified conditions.
- LINK: Represents relationships between database tables.
- USING: Specifies the common field used to link two database tables.
- ADD: Inserts a new record into a database table.
- UPDATE: Modifies existing information in a database record.
- COMBINE: Brings together information, such as a patient's first name and last name.
- REMOVE: Eliminates unwanted records or duplicate results from the output.
- ARRANGE: Organises records in a specified order.
- SORT: Organises records according to specified fields, such as alphabetical order.
- THEN: Indicates the next step or operation in a sequence.
- DISPLAY: Presents information or results to the user.
- END: Marks the end of an algorithm.

### Purpose of Pseudocode in This Project:
In the current hospital database system, pseudocode has been applied to show the logical process through which the data from various database tables can be extracted, connected, sorted and displayed.

---
## Flowcharts
Flowcharts are used in this project to diagrammatically show the processes, decisions and validations made during the implementation of the hospital database project. The flowcharts were created using draw.io.

The flowcharts that have been used in this project are of three types:
### Project Workflow:
Shows the entire workflow of the project from understanding assignment instructions, designing ERD to database development, SQL query development and testing and finally writing on GitHub.

### Database Development:
Shows all the process that are done during the creation of the hospital_database, definition of the database tables, keys and constraints, and validation of the tables and their relationship.

### Data Preparation and Validation:
Describes how the fictional datasets are prepared, imported from the csv files and validated.

---

## SQL Queries
The following section presents the SQL queries contributed by each team member. For each query, a brief explanation is provided to describe its purpose and the information it retrieves from the database.

```sql
USE hospital_database;
```

**Query 1:** Prints a list of all doctors based at a particular hospital.
```sql
SELECT *
FROM doctors
WHERE hospital_id = 'H006';
```

**Query 2:** Prints a list of all prescriptions for a particular patient, ordered by the prescription date.
```sql
SELECT *
FROM prescriptions
WHERE patient_id = 'P106'
ORDER BY prescription_date;
```

**Query 3:** Prints a list of all prescriptions that a particular doctor has prescribed.
```sql
SELECT *
FROM prescriptions
WHERE doctor_id = 'D061';
```

**Query 4:** Prints a table showing all prescriptions ordered by the patient name alphabetically.
```sql
SELECT patients.first_name, patients.last_name,
       medications.medication_name, prescriptions.prescription_date
FROM prescriptions, patients, medications
WHERE prescriptions.patient_id = patients.patient_id
  AND prescriptions.medication_id = medications.medication_id
ORDER BY patients.last_name, patients.first_name;
```

**Query 5:** Verifies a newly added patient in the database, including their registered doctor and hospital.
```sql
SELECT p.patient_id, p.first_name, p.last_name, p.address,
       CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
       h.hospital_name
FROM patients p
JOIN doctors d ON d.doctor_id = p.doctor_id
JOIN hospitals h ON h.hospital_id = d.hospital_id
WHERE p.patient_id = 'P601';
```

**Query 6:** Modifies the address details of an existing patient and verifies the update.
```sql
UPDATE patients
SET address = '45 Elm Road, Exeter, Devon, EX4 7HH'
WHERE patient_id = 'P001';

SELECT patient_id, first_name, last_name, address
FROM patients
WHERE patient_id = 'P001';
```

**Query 7:** Prints a list of all patient names and addresses for patients registered to doctors based at one particular hospital.
```sql
SELECT CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       p.address
FROM patients p
JOIN doctors d ON d.doctor_id = p.doctor_id
JOIN hospitals h ON h.hospital_id = d.hospital_id
WHERE h.hospital_name = 'Ashford General Hospital'
ORDER BY p.last_name, p.first_name;
```

**Query 8:** Prints a list of all doctors based at Teaching hospitals accredited between 2015 and 2024.
```sql
SELECT d.doctor_id,
       CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
       h.hospital_name,
       h.accreditation_date
FROM doctors d
JOIN hospitals h ON h.hospital_id = d.hospital_id
WHERE h.hospital_type = 'Teaching'
  AND h.accreditation_date BETWEEN '2015-01-01' AND '2024-12-31'
ORDER BY h.hospital_name, d.last_name;
```

**Query 9:** Lists all patients who may have a particular disease based on which medication they have been prescribed.
```sql
SELECT DISTINCT p.patient_id,
       CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       ds.disease_name
FROM patients p
JOIN prescriptions pr ON p.patient_id = pr.patient_id
JOIN medications m ON pr.medication_id = m.medication_id
JOIN disease_medication dm ON m.medication_id = dm.medication_id
JOIN diseases ds ON dm.disease_id = ds.disease_id
WHERE ds.disease_name = 'Type 2 Diabetes'
ORDER BY patient_name;
```

**Query 10:** Lists all doctors who specialize in a particular disease.
```sql
SELECT d.doctor_id, d.first_name, d.last_name, dis.disease_name
FROM doctors d
INNER JOIN doctor_disease dd ON d.doctor_id = dd.doctor_id
INNER JOIN diseases dis ON dd.disease_id = dis.disease_id
WHERE dis.disease_name = 'Asthma';
```

**Query 11:** Lists all lab results for all patients over the age of 60.
```sql
SELECT l.lab_result_id, p.first_name, p.last_name, p.date_of_birth,
       l.test_type, l.test_result, l.test_date
FROM lab_results l
JOIN patients p ON l.patient_id = p.patient_id
WHERE YEAR(CURDATE()) - YEAR(p.date_of_birth) > 60;
```

**Query 12:** Prints a list of all appointments for a given patient.
```sql
SELECT a.appointment_id, p.first_name, p.last_name,
       d.first_name, d.last_name, a.appointment_datetime
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE p.patient_id = 'P001'
ORDER BY a.appointment_datetime;
```

**Query 13:** Prints a list of all appointments for a given doctor.
```sql
SELECT a.appointment_id, d.first_name, d.last_name,
       p.first_name, p.last_name, a.appointment_datetime
FROM appointments a
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN patients p ON a.patient_id = p.patient_id
WHERE d.doctor_id = 'D003'
ORDER BY a.appointment_datetime;
```

**Query 14:** Prints all prescriptions made from a particular hospital ordered alphabetically by the name of the medication being prescribed.
```sql
SELECT m.medication_name,
       CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
       CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       h.hospital_name
FROM prescriptions pr
JOIN medications m ON pr.medication_id = m.medication_id
JOIN doctors d ON pr.doctor_id = d.doctor_id
JOIN patients p ON pr.patient_id = p.patient_id
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.hospital_name = 'Riverside University Hospital'
ORDER BY m.medication_name;
```

**Query 15:** Prints a list of all lab results from all hospitals that were accredited between 2013 and 2020.
```sql
SELECT lr.lab_result_id, lr.test_type, lr.test_result, lr.test_date,
       h.hospital_name, h.accreditation_date
FROM lab_results lr
JOIN doctors d ON lr.doctor_id = d.doctor_id
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE YEAR(h.accreditation_date) BETWEEN 2013 AND 2020;
```

**Query 16:** Prints the name of the doctor who has made the most prescriptions.
```sql
SELECT d.doctor_id, d.first_name, d.last_name, COUNT(pr.prescription_id) AS total
FROM doctors d
JOIN prescriptions pr ON d.doctor_id = pr.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name
ORDER BY total DESC
LIMIT 1;
```

**Query 17:** Prints a list of all doctors at the hospital with the biggest size (number of beds).
```sql
SELECT d.doctor_id, d.first_name, d.last_name, h.hospital_name, h.bed_count
FROM doctors d
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.bed_count = (SELECT MAX(bed_count) FROM hospitals);
```

**Query 18:** Prints a list of all hospital names which were accredited prior to 2015 and have Emergency Service facilities.
```sql
SELECT hospital_name
FROM hospitals
WHERE YEAR(accreditation_date) < 2015
  AND emergency_service_availability = 1;
```

**Query 19:** Prints a list of patients registered with doctors who are based at a hospital with fewer than 400 beds.
```sql
SELECT p.patient_id, p.first_name, p.last_name, h.hospital_name, h.bed_count
FROM patients p
JOIN doctors d ON p.doctor_id = d.doctor_id
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.bed_count < 400;
```
