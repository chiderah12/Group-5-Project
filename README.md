# Collaborative Coding Project: Group 5
# Hospital Management Database

## Project Overview
This project is Group 5's submission for the HPDM172 Computational Skills for Health and Life Sciences module.

The project aimed to design and implement a relational hospital management database using MySQL, and curated the journey on GitHub. The database was created to model real-world regional-hospital records by storing and managing information relating to hospitals, doctors, patients, medications, prescriptions, diseases, appointments and laboratory results.

The completed database supports a range of analytical and management tasks through SQL queires that retrieve, update, and analyse healthcare data.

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

### GitHub
Included in Group 5's GitHub;
- Team Portfolio: meeting minutes, agendas, action plan
- Planning documents
- CSV dataset tables
- MySQL database
- SQL queries
- AI declaration

---

## Contributions
As part of our collaborative coding project, we each took on individual roles to ensure the smooth completion of the project. By distributing tasks across the team, we were able to approach the project in a structured and efficient manner, from database design through to query development and testing. The following section provides an overview of each member's contributions and the work they completed throughout the project.

| Name(s) | Responsibilities |
|---------|------------------|
| Chidera | Create group repository |
| Chidera, Mahesh, Manasi | Work on developing MySQL queries |
| Manasi | Create hospital database on SQL |
| Maryam | Documentation: Meeting minutes, agendas, action plan |
| Maryam | Generate the datasets |
| Maryam, Sona, Chidera | Responsibility over Readme file |
| Manasi, Sona | Create pseudocode |
| Sona | Curate the ERD | 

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

## Flowchart/Pseudocode
EDIT; The following section outlines the pseudocode created to plan the project's database operations and SQL queries. The pseudocode provides a clear representation of the intended logic and workflow before implementation, helping to organise and validate the proposed solutions.

WRITE HERE EXPLANATION

---

## SQL Queries
EDIT; The following section presents the SQL queries contributed by each team member. For each query, a brief explanation is provided to describe its purpose, logic, and the information it retrieves from the database.

WRITE HERE EXPLANATION FOR EACH SQL QUERY
