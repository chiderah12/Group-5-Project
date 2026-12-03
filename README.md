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
- Meeting minutes and agendas
- FILL IN
- FILL IN
- FILL IN
- FILL IN

---

## Contributions
As part of our collaborative coding project, we each took on individual roles to ensure the smooth completion of the project.
| Name(s) | Responsibilities |
|---------|------------------|
| Maryam | Documentation: Meeting minutes and agendas |
| Chidera | Curate a flowchart (planning) |
| Sona | Curate the ERD |
| Maryam | Generate the datasets |
| Manasi, Chidera, Mahesh | Work on developing MySQL queries |
| Maryam, Sona | Responsibility over Readme file |

---

## Database Structure
The database consisted of the following tables;

| Table Name | Purpose |
|------------|---------|
| hospitals | Stores information about hospitals; including accreditation, status and capacity |
| doctors | Stores personal doctor information: address, DOB and ID numbers |
| patients | Stores personal patient information: address, DOB, ID numbers and doctor they have been assigned |
| medications | Stores ID numbers for available medication |
| diseases | Stores ID numbers for known diseases in these hospitals |
| prescriptions | Records prescription ID numbers, patient affected, doctor advised, medication prescribed and date |
| appointments | Stores a record of upcoming appointments within the next 3 months: appointment ID, patient, doctor and date+time of the appointment |
| labresults | Stores a record of lab tests run for a specific hospital. Includes patient and doctor information, test type, result and date conducted |
| doctor_disease | Lists which doctor specialises in which known disease |
| disease_medication | Lists the medications associated to known diseases |

---
