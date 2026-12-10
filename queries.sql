USE hospital_database;

-- still working on 1-9, pushing 10 to 19 first so the repo has something

# 10 asthma doctors
select doctors.doctor_id, doctors.first_name, doctors.last_name, diseases.disease_name from doctors
inner join doctor_disease on doctors.doctor_id = doctor_disease.doctor_id
inner join diseases on doctor_disease.disease_id = diseases.disease_id where diseases.disease_name = 'Asthma';


-- query 11
-- lab results for anyone over 60 (just subtracting birth year from current year)
SELECT l.lab_result_id, p.first_name, p.last_name, p.date_of_birth, l.test_type, l.test_result, l.test_date
from lab_results l
  join patients p on l.patient_id = p.patient_id
where YEAR(CURDATE()) - YEAR(p.date_of_birth) > 60;

-- 12. patient appointments (changed to P001 because P0001 gave empty set)
SELECT a.appointment_id, p.first_name, p.last_name, d.first_name, d.last_name, a.appointment_datetime
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE p.patient_id = 'P001'
ORDER BY a.appointment_datetime;

-- 13 same thing but for doctor D001
SELECT a.appointment_id, d.first_name, d.last_name, p.first_name, p.last_name, a.appointment_datetime
FROM appointments a
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN patients p ON a.patient_id = p.patient_id
WHERE d.doctor_id = 'D001'
ORDER BY a.appointment_datetime;

-- q14 riverside hospital prescriptions
-- had to use concat to merge first and last name otherwise it shows 6 columns instead of 4
select m.medication_name, concat(d.first_name, ' ', d.last_name) doctor_name,
concat(p.first_name, ' ', p.last_name) as patient_name, h.hospital_name
from prescriptions pr
join medications m on pr.medication_id = m.medication_id
join doctors d on pr.doctor_id = d.doctor_id
join patients p on pr.patient_id = p.patient_id
join hospitals h on d.hospital_id = h.hospital_id
where h.hospital_name = 'Riverside University Hospital'
order by m.medication_name;

# lab results from 2013-2020 accredited hospitals
SELECT lr.lab_result_id, lr.test_type, lr.test_result, lr.test_date, h.hospital_name, h.accreditation_date
from lab_results lr
join doctors d on lr.doctor_id = d.doctor_id
join hospitals h on d.hospital_id = h.hospital_id
where year(h.accreditation_date) between 2013 and 2020;

-- 16) doctor with most prescriptions
select d.doctor_id, d.first_name, d.last_name, count(*) as total
from doctors d
inner join prescriptions pr on d.doctor_id = pr.doctor_id
group by d.doctor_id, d.first_name, d.last_name
order by total desc limit 1;

-- 17 doctors at the biggest hospital
-- took a bit to get the subquery working here
SELECT d.doctor_id, d.first_name, d.last_name, h.hospital_name, h.bed_count
FROM doctors d
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.bed_count = (
    select max(bed_count) from hospitals
);

-- q18 pre 2015 emergency hospitals (1 means available)
select hospital_name from hospitals where year(accreditation_date) < 2015 and emergency_service_availability = 1;

-- last one (19) - patients in hospitals with less than 400 beds
SELECT p.patient_id, p.first_name, p.last_name, h.hospital_name, h.bed_count
from patients p
inner join doctors d on p.doctor_id = d.doctor_id
join hospitals h on d.hospital_id = h.hospital_id
where h.bed_count < 400;
