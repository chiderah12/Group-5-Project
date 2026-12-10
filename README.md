# Pseudocode
Pseudocode is a basic version of an algorithm, using simple English statements and programming constructs. Pseudocode is not a part of programming languages but is based on logic only.

## How to Write Pseudocode:

The following set of keywords and convention is adopted in this project:

BEGIN: Marks the start of an algorithm.

END: Marks the end of an algorithm.

SET: Assigns a value.

RETRIEVE: Obtains records from the database.

LINK: Represents relationships between database tables.

ARRANGE: Organises records in a specified order.

DISPLAY: Presents the information or results.

Indentation: Organises steps and shows the sequence of operations.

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
