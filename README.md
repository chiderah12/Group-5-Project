# Collaborative Coding Project: Group 5
# Hospital Management Database

Link to GitHub Repository: https://github.com/chiderah12/Group-5-Project.git

## Project Overview
This project is Group 5's submission for the HPDM172 Computational Skills for Health and Life Sciences module.

The project aimed to design and implement a relational hospital management database using MySQL, and curated the journey on GitHub. The mock database was created to model real-world regional-hospital records by storing and managing information relating to hospitals, doctors, patients, medications, prescriptions, diseases, appointments and laboratory results. All information is ficitional.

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
| Student1, Student4, Student5 | Create README file |
| Student3 | Manage database setup on SQL (incl data validation/errror correction) |
| Student3 | Create flowcharts|
| Student4 | Documentation: Meeting minutes, agendas, action plan |
| Student4 | Generate datasets |
| Student2, Student3, Student5 | Create pseudocode |
| Student5 | Create ERD | 

---

## Repository Structure and Usage
The repository has been organised to separate project documentation, datasets, database scripts, and supporting materials. 

### GitHub Repository
Included in Group 5's Repository;
- README file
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
| Planning Docs/ERD_FINAL_1 | Entity Relationship Diagram and supporting database design documentation |
| Planning Docs/SQL Queries Pseudocode.md | Planning documents outlining the logic and structure of the SQL solutions |
| Planning Docs/Flowcharts.pdf | Visualises workflows, decision points, and key database processes before implementation. |
| datasets/hospital_database.sql | MySQL script used to create and populate the hospital management database |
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
| `appointments` | Stores a record of upcoming appointments: appointment ID, patient, doctor and date+time of the appointment |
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
3. Database → Reverse Engineer was used to generate the ERD from the existing database.
4. The tables, columns and keys were reviewed, and the relationship lines were checked against the brief.
5. The tables were arranged so the relationships are easy to read, and a title and legend were added.
6. The diagram was exported as Planning Docs/ERD_FINAL_1.pdf and saved in the repository.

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

### Purpose of Pseudocode in This Project:
In the current hospital database system, pseudocode has been applied to show the logical process through which the data from various database tables can be retrieved, connected, sorted and displayed.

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

| No. | Query name | Purpose | 
|---|---|---|
| 1 | `doctors_at_hospital` | Lists all doctors based at one hospital. | 
| 2 | `prescriptions_for_patient` | Lists one patient's prescriptions, oldest first, so their medication history can be reviewed. | 
| 3 | `prescriptions_by_doctor` | Lists every prescription written by one doctor. | 
| 4 | `all_prescriptions_by_patient_name` | Shows every prescription with the patient's name, medication and date, sorted alphabetically by patient first name. |
| 5 | `new_patient_with_doctor` | Shows a newly registered patient with their doctor and hospital. | 
| 6 | `modify_patient_address` | Updates an existing patient's address, then displays the updated record to confirm it. | 
| 7 | `patient_addresses_for_hospital` | Lists the names and addresses of patients registered with doctors at one hospital | 
| 8 | `doctors_at_teaching_hospitals_2015_2024` | Lists doctors at Teaching hospitals accredited between 2015 and 2024, with the hospital and accreditation date. |
| 9 | `patients_who_may_have_disease` | Lists patients prescribed a medication used to treat a chosen disease, so they may have that condition. | 
| 10 | `doctors_specialising_in_disease` | Lists the doctors who are specialists in a chosen disease. | 
| 11 | `lab_results_patients_over_60` | Lists all lab results, with test type and date, for patients older than 60. | 
| 12 | `appointments_for_patient` | Lists all appointments for one patient, with the doctor, in date order. | 
| 13 | `appointments_for_doctor` | Lists all appointments for one doctor, with the patients, in date order. | 
| 14 | `prescriptions_from_hospital` | Lists the prescriptions made from one hospital, showing medication, doctor, patient and hospital, ordered by medication name. | 
| 15 | `lab_results_hospitals_accredited_2013_2020` | Lists lab results from doctors at hospitals accredited between 2013 and 2020, with the hospital and accreditation date. | 
| 16 | `doctor_with_most_prescriptions` | Counts each doctor's prescriptions and returns the doctor who has written the most. | 
| 17 | `doctors_at_biggest_hospital` | Lists all doctors who work at the hospital with the most beds. |
| 18 | `hospitals_accredited_before_2015_with_emergency` | Lists hospitals accredited before 2015 that have emergency service facilities. |
| 19 | `patients_of_hospitals_under_400_beds` | Lists patients registered with doctors at hospitals that have fewer than 400 beds, with the hospital and its bed count. |
