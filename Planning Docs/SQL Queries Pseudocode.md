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
  SET patient ID to P106
  RETRIEVE all prescription records from the prescriptions table
  WHERE patient ID matches P106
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
  ARRANGE the records alphabetically by patient first name
  THEN by patient last name
  DISPLAY patient name, medication name and prescription date
END
```

## Query 5: Add a new patient registered with a doctor
```
BEGIN
  INPUT new patient ID, doctor ID, first name, last name, date of birth and address
  ADD the new patient record to the patients table
  RETRIEVE the newly added patient record
  LINK the patient to the registered doctor
  LINK the doctor to the respective hospital
  DISPLAY patient ID, first name, last name, address, doctor name and hospital name
END
```

## Query 6: Modify the address of an existing patient
```
BEGIN
  INPUT patient ID and new address
  IDENTIFY the patient using the patient ID
  UPDATE the address of the selected patient
  RETRIEVE the updated patient record
  DISPLAY patient ID, first name, last name and updated address
END
```

## Query 7: List patient names and addresses for a particular hospital
```
BEGIN
  INPUT hospital name
  LINK patients table with doctors table using doctor ID
  LINK doctors table with hospitals table using hospital ID
  FILTER records for the selected hospital
  COMBINE patient first name and last name
  SORT patients by last name and first name
  DISPLAY patient name and address
END
```
## Query 8: List all doctors based at Teaching hospitals accredited between 2015 and 2024
```
BEGIN
  LINK doctors table with hospitals table using hospital ID
  FILTER hospitals where hospital type is Teaching
  FILTER accreditation dates between 1 January 2015 and 31 December 2024
  COMBINE doctor first name and last name
  SORT results by hospital name and doctor last name
  DISPLAY doctor ID, doctor name, hospital name and accreditation date
END
```

## Query 9: List patients who may have a particular disease based on prescribed medication
```
BEGIN
  INPUT disease name
  LINK patients table with prescriptions table using patient ID
  LINK prescriptions table with medications table using medication ID
  LINK medications table with disease_medication table using medication ID
  LINK disease_medication table with diseases table using disease ID
  FILTER records for the selected disease
  COMBINE patient first name and last name
  REMOVE duplicate patient results
  SORT results by patient name
  DISPLAY patient ID, patient name and disease name
END
```

## Query 10: List all doctors who specialise in a particular disease
```
BEGIN
SET disease name to Asthma
LINK doctors table with doctor_disease table using doctor ID
LINK doctor_disease table with diseases table using disease ID
FILTER records where disease name matches Asthma
DISPLAY doctor ID, first name, last name and disease name
END
```

## Query 11: List all lab results for patients over the age of 60
```
BEGIN
LINK lab_results table with patients table using patient ID
CALCULATE patient age in full years from date of birth to current date
FILTER records where patient age is greater than 60
DISPLAY lab result ID, patient first name, last name, date of birth, test type, test result and test date
END
```

## Query 12: List all appointments for a particular patient
```
BEGIN
SET patient ID to P001
LINK appointments table with patients table using patient ID
LINK appointments table with doctors table using doctor ID
FILTER records where patient ID matches P001
SORT results by appointment date and time
DISPLAY appointment ID, patient name, doctor name and appointment date and time
END
```

## Query 13: List all appointments for a particular doctor
```
BEGIN
SET doctor ID to D003
LINK appointments table with doctors table using doctor ID
LINK appointments table with patients table using patient ID
FILTER records where doctor ID matches D003
SORT results by appointment date and time
DISPLAY appointment ID, doctor name, patient name and appointment date and time
END
```

## Query 14: List prescriptions from a particular hospital ordered by medication name
```
BEGIN
SET hospital name to Riverside University Hospital
LINK prescriptions table with medications table using medication ID
LINK prescriptions table with doctors table using doctor ID
LINK prescriptions table with patients table using patient ID
LINK doctors table with hospitals table using hospital ID
FILTER records where hospital name matches Riverside University Hospital
COMBINE doctor first name and last name into doctor name
COMBINE patient first name and last name into patient name
SORT results alphabetically by medication name
DISPLAY medication name, doctor name, patient name and hospital name
END
```

## Query 15: List all lab results from hospitals accredited between 2013 and 2020
```
BEGIN
LINK lab_results table with doctors table using doctor ID
LINK doctors table with hospitals table using hospital ID
FILTER hospitals where accreditation year is between 2013 and 2020
DISPLAY lab result ID, test type, test result, test date, hospital name and accreditation date
END
```

## Query 16: Identify the doctor who has written the most prescriptions
```
BEGIN
LINK doctors table with prescriptions table using doctor ID
GROUP records by doctor ID, first name and last name
COUNT total prescriptions for each doctor
SORT results by total prescriptions in descending order
KEEP only the top 1 record
DISPLAY doctor ID, first name, last name and total prescriptions
END
```

## Query 17: List all doctors at the hospital with the largest bed count
```
BEGIN
FIND the maximum bed count from the hospitals table
LINK doctors table with hospitals table using hospital ID
FILTER records where hospital bed count matches the maximum bed count
DISPLAY doctor ID, first name, last name, hospital name and bed count
END
```

## Query 18: List hospitals accredited before 2015 with emergency services
```
BEGIN
RETRIEVE hospital names from the hospitals table
FILTER records where accreditation year is before 2015
AND emergency service availability is true
DISPLAY the list of hospital names
END
```

## Query 19: List patients registered with doctors at hospitals with fewer than 400 beds
```
BEGIN
LINK patients table with doctors table using doctor ID
LINK doctors table with hospitals table using hospital ID
FILTER records where hospital bed count is less than 400
DISPLAY patient ID, first name, last name, hospital name and bed count
END
```
