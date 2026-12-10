# Pseudocode
Pseudocode is a basic version of an algorithm, using simple English statements and programming constructs. Pseudocode is not a part of programming languages but is based on logic only.

## How to Write Pseudocode:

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

  
## Purpose of Pseudocode in This Project:

In the current hospital database system, pseudocode has been applied to show the logical process through which the data from various database tables can be extracted, connected, sorted and displayed.



## Query 1: Display Doctors at a Particular Hospital
```
BEGIN
  SET hospital ID to H006
  RETRIEVE all doctor records from the doctors table
  WHERE hospital ID matches H006
  DISPLAY the list of doctors
END
```

## Query 2: Display Prescriptions for a Particular Patient
```
BEGIN
  SET patient ID to 106
  RETRIEVE all prescription records from the prescriptions table
  WHERE patient ID matches 106
  ARRANGE the prescription records by prescription date
  DISPLAY the list of prescriptions
END
```

## Query 3: Display Prescriptions Prescribed by a Particular Doctor
```
BEGIN
  SET doctor ID to D061
  RETRIEVE all prescription records from the prescriptions table
  WHERE doctor ID matches D061
  DISPLAY the list of prescriptions
END
```

## Query 4: Display All Prescriptions in Alphabetical Order of Patient Name
```
BEGIN
  RETRIEVE patient first name and last name, medication name and prescription date
  LINK the prescriptions table with the patients table
  USING patient ID
  LINK the prescriptions table with the medications table
  USING medication ID
  ARRANGE the records alphabetically by patient last name
  THEN by patient first name
  DISPLAY patient name, medication name and prescription date
END
```
#Flowcharts
Flowcharts are used in this project to diagrammatically show the processes, decisions and validations made during the implementation of the hospital database project. 
The flowcharts that have been used in this project are of three types and include:
Project Workflow:
Shows the entire workflow of the project from understanding assignment instructions, designing ERD to database development, SQL query development and testing and finally writing on GitHub.

Database Development:
Shows all the process that are done during the creation of the hospital_database, definition of the database tables, keys and constraints, and validation of the tables and their relationship.

Data Preparation and Validation:
Describes how the fictional datasets are prepared, imported from the csv files and validated.
