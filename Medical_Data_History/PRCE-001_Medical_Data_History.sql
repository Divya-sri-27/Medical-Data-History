-- TASK 2 QUERIES
USE project_medical_data_history;

SHOW TABLES;

-- QUERY-1
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';

-- QUERY-2

SELECT first_name, last_name
FROM patients 
WHERE allergies IS NULL;

-- QUERY-3

SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';

-- QUERY-4

SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;

-- QUERY-5

SELECT patient_id, first_name, last_name, allergies
FROM patients
WHERE allergies IS NULL;

-- Task 5: UPDATE attempted but blocked because the database
-- account does not have UPDATE permission.
-- COALESCE was used separately to display NKA for NULL values.
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;

SELECT
    patient_id,
    first_name,
    last_name,
    allergies,
    COALESCE(allergies, 'NKA') AS updated_allergies
FROM patients;

-- QUERY-6

SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;

-- QUERY-7

SELECT p.first_name, p.last_name, pr.province_name
FROM patients AS p
JOIN province_names AS pr
    ON p.province_id = pr.province_id;

-- QUERY-8

SELECT COUNT(*) AS patient_count
FROM patients
WHERE YEAR(birth_date) = 2010;

-- QUERY-9

SELECT first_name, last_name, height
FROM patients
WHERE height = (
    SELECT MAX(height)
    FROM patients
);

-- QUERY-10

SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);

-- QUERY-11

SELECT COUNT(*) AS total_admissions
FROM admissions;

-- QUERY-12

SELECT *
FROM admissions
WHERE admission_date = discharge_date;

-- QUERY-13

SELECT COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;

-- QUERY-14

SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

-- QUERY-15

SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160
  AND weight > 70;

-- QUERY-16

SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;

-- QUERY-17

SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(*) = 1;

-- QUERY-18

SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 'S%s'
  AND LENGTH(first_name) >= 6;

-- QUERY-19

SELECT DISTINCT p.patient_id, p.first_name, p.last_name
FROM patients AS p
JOIN admissions AS a
    ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';

-- QUERY-20

SELECT first_name
FROM patients
ORDER BY LENGTH(first_name) ASC,
         first_name ASC;

-- QUERY-21

SELECT
    SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_patients,
    SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_patients
FROM patients;

-- QUERY-22

SELECT
    SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_patients,
    SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_patients
FROM patients;

-- QUERY-23

SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

-- QUERY-24

SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC, city ASC;

-- QUERY-25

SELECT first_name, last_name, 'Patient' AS role
FROM patients

UNION ALL

SELECT first_name, last_name, 'Doctor' AS role
FROM doctors;

-- QUERY-26

SELECT allergies, COUNT(*) AS total_patients
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total_patients DESC;

-- QUERY-27

SELECT first_name, last_name, birth_date
FROM patients
WHERE birth_date >= '1970-01-01'
  AND birth_date < '1980-01-01'
ORDER BY birth_date ASC;

-- QUERY-28

SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS full_name
FROM patients
ORDER BY first_name DESC;

-- QUERY-29

SELECT province_id, SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000;

-- QUERY-30

SELECT MAX(weight) - MIN(weight) AS weight_difference
FROM patients
WHERE last_name = 'Maroni';

-- QUERY-31

SELECT
    days.day_num,
    COUNT(a.admission_date) AS total_admissions
FROM (
    SELECT 1 AS day_num
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
    UNION ALL SELECT 5
    UNION ALL SELECT 6
    UNION ALL SELECT 7
    UNION ALL SELECT 8
    UNION ALL SELECT 9
    UNION ALL SELECT 10
    UNION ALL SELECT 11
    UNION ALL SELECT 12
    UNION ALL SELECT 13
    UNION ALL SELECT 14
    UNION ALL SELECT 15
    UNION ALL SELECT 16
    UNION ALL SELECT 17
    UNION ALL SELECT 18
    UNION ALL SELECT 19
    UNION ALL SELECT 20
    UNION ALL SELECT 21
    UNION ALL SELECT 22
    UNION ALL SELECT 23
    UNION ALL SELECT 24
    UNION ALL SELECT 25
    UNION ALL SELECT 26
    UNION ALL SELECT 27
    UNION ALL SELECT 28
    UNION ALL SELECT 29
    UNION ALL SELECT 30
    UNION ALL SELECT 31
) AS days
LEFT JOIN admissions AS a
    ON DAY(a.admission_date) = days.day_num
GROUP BY days.day_num
ORDER BY total_admissions DESC, days.day_num ASC;

-- QUERY-32

SELECT
    FLOOR(weight / 10) * 10 AS weight_group,
    COUNT(*) AS total_patients
FROM patients
WHERE weight IS NOT NULL
GROUP BY FLOOR(weight / 10) * 10
ORDER BY weight_group DESC;

-- QUERY-33
SELECT
    patient_id,
    weight,
    height,
    CASE
        WHEN height > 0
         AND weight / POWER(height / 100.0, 2) >= 30
        THEN 1
        ELSE 0
    END AS isObese
FROM patients;

-- QUERY-34

SELECT
    p.patient_id,
    p.first_name,
    p.last_name,
    d.specialty
FROM patients AS p
JOIN admissions AS a
    ON p.patient_id = a.patient_id
JOIN doctors AS d
    ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';

-- QUERY-35

SELECT DISTINCT
    p.patient_id,
    CONCAT(
        p.patient_id,
        LENGTH(p.last_name),
        YEAR(p.birth_date)
    ) AS temp_password
FROM patients AS p
JOIN admissions AS a
    ON p.patient_id = a.patient_id;

















