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
