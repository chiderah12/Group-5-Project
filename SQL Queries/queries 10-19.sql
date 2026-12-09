USE hospital_database;

-- specialists for Asthma
SELECT d.doctor_id, d.first_name, d.last_name, dis.disease_name
FROM doctors d
INNER JOIN doctor_disease dd ON d.doctor_id = dd.doctor_id
INNER JOIN diseases dis ON dd.disease_id = dis.disease_id
WHERE dis.disease_name = 'Asthma';

-- lab results for over 60s
select l.lab_result_id, p.first_name, p.last_name, p.date_of_birth, l.test_type, l.test_result, l.test_date
from lab_results l
join patients p on l.patient_id = p.patient_id
where YEAR(CURDATE()) - YEAR(p.date_of_birth) > 60;

-- patient appointments
SELECT a.appointment_id, p.first_name, p.last_name, d.first_name, d.last_name, a.appointment_datetime
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE p.patient_id = 'P001'
ORDER BY a.appointment_datetime;

-- doctor appointments
SELECT a.appointment_id, d.first_name, d.last_name, p.first_name, p.last_name, a.appointment_datetime
FROM appointments a
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN patients p ON a.patient_id = p.patient_id
WHERE d.doctor_id = 'D003'
ORDER BY a.appointment_datetime;

-- hospital prescriptions report (4 columns only)
SELECT m.medication_name,
CONCAT(d.first_name, ' ', d.last_name) as doctor_name,
CONCAT(p.first_name, ' ', p.last_name) as patient_name,
h.hospital_name
FROM prescriptions pr
JOIN medications m ON pr.medication_id = m.medication_id
JOIN doctors d ON pr.doctor_id = d.doctor_id
JOIN patients p ON pr.patient_id = p.patient_id
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.hospital_name = 'Riverside Hospital'
ORDER BY m.medication_name;

-- lab results from hospitals accredited 2013 to 2020
select lr.lab_result_id, lr.test_type, lr.test_result, lr.test_date, h.hospital_name, h.accreditation_date
from lab_results lr
join doctors d on lr.doctor_id = d.doctor_id
join hospitals h on d.hospital_id = h.hospital_id
where YEAR(h.accreditation_date) between 2013 and 2020;

-- doctor with most prescriptions
SELECT d.doctor_id, d.first_name, d.last_name, COUNT(pr.prescription_id) AS total
FROM doctors d
JOIN prescriptions pr ON d.doctor_id = pr.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name
ORDER BY total DESC
LIMIT 1;

-- doctors at biggest hospital
select d.doctor_id, d.first_name, d.last_name, h.hospital_name, h.bed_count
from doctors d
join hospitals h on d.hospital_id = h.hospital_id
where h.bed_count = (select max(bed_count) from hospitals);

--  pre 2015 hospitals with emergency services
SELECT hospital_name FROM hospitals
WHERE YEAR(accreditation_date) < 2015 AND emergency_service_availability = 1;

-- patients at hospitals under 400 beds
SELECT p.patient_id, p.first_name, p.last_name, h.hospital_name, h.bed_count
FROM patients p
JOIN doctors d ON p.doctor_id = d.doctor_id
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.bed_count < 400;
