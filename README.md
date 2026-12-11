# Medical Data History — SQL & Docker Project

## Project Overview

**Medical Data History** is a SQL practice and database-querying project built around a medical records database. It demonstrates how to retrieve, filter, join, group, aggregate, and transform patient and hospital-admission data using **MySQL 5.7**. Docker is included to build and run a MySQL database container.

The project report documents 35 numbered query tasks and the challenges encountered while working with the database.

> **Important:** This repository contains the SQL query script and project report, but the supplied project archive does not contain the database schema or patient data. You must obtain the authorized database setup/data separately before running the queries. The Dockerfile creates a MySQL image; it does not automatically populate the database.

## Objectives

- Query patient, admission, doctor, and province information.
- Practice filtering, sorting, joins, subqueries, grouping, and aggregate functions.
- Use SQL string, date, numeric, and conditional functions.
- Calculate derived fields, including BMI-based obesity indicators.
- Build and run a MySQL 5.7 Docker image.
- Document database permissions and MySQL-version compatibility challenges.

## Technology Stack

- **Database:** MySQL 5.7
- **SQL client:** MySQL Workbench
- **Containerization:** Docker
- **Documentation:** Microsoft Word (`.docx`)
- **Query language:** SQL

## Repository Structure

```text
Medical_Data_History/
├── README.md
├── Dockerfile
├── PRCE-001_Medical_Data_History.sql
├── PRCE-001_Medical_Data_History_Report.docx
└── Screenshots/
    ├── Dockerfile.png
    ├── Dockerfile_folder.png
    ├── Docker_Build_Success.png
    ├── Docker_Images.png
    └── Docker_Container.png
```

## Database Overview

The SQL script uses the database:

```sql
project_medical_data_history
```

The four tables referenced in the project are:

| Table | Purpose indicated by the queries |
|---|---|
| `patients` | Patient details such as name, gender, birth date, height, weight, allergies, city, and province |
| `admissions` | Admission dates, discharge dates, diagnoses, patient IDs, and attending doctor IDs |
| `doctors` | Doctor names and specialties |
| `province_names` | Province IDs and province names |

The table descriptions above are inferred from the columns used in the supplied SQL. The actual schema definition is not included in this repository.

## SQL Concepts Covered

The SQL file contains 35 numbered query sections covering:

1. Filtering male patient records.
2. Finding patients with `NULL` allergy values.
3. Pattern matching with `LIKE`.
4. Filtering values with `BETWEEN`.
5. Attempting to update missing allergy values and displaying a fallback with `COALESCE()`.
6. Combining first and last names with `CONCAT()`.
7. Joining patients with province names.
8. Counting patients born in a selected year.
9. Finding the tallest patient using `MAX()` and a subquery.
10. Filtering selected patient IDs with `IN`.
11. Counting admissions.
12. Finding admissions where admission and discharge dates match.
13. Counting admissions for a specific patient.
14. Retrieving distinct cities for a province.
15. Applying multiple conditions with `AND`.
16. Extracting and sorting distinct birth years.
17. Finding first names that occur only once with `GROUP BY` and `HAVING`.
18. Pattern matching names by starting and ending characters.
19. Joining patients and admissions to find a diagnosis.
20. Sorting names by string length.
21–22. Conditional aggregation to count male and female patients (the supplied task list repeats this query).
23. Finding repeated patient/diagnosis combinations.
24. Counting patients by city.
25. Combining patient and doctor names using `UNION ALL`.
26. Counting non-`NULL` allergy values.
27. Filtering patients born in the 1970s.
28. Formatting names with `UPPER()` and `LOWER()`.
29. Grouping patient height totals by province with `HAVING`.
30. Calculating the weight difference for patients with a selected surname.
31. Counting admissions by day of the month using a MySQL 5.7-compatible derived table.
32. Grouping patients into weight ranges.
33. Calculating an obesity indicator using a BMI formula and `CASE`.
34. Joining patients, admissions, and doctors with diagnosis and doctor-name filters.
35. Creating a demonstration temporary-password string from patient fields.

**Security note:** Query 35 is an educational string-concatenation exercise, not a secure password-generation method. Do not use personal or medical data to create real passwords or credentials.

## Docker Configuration

The supplied `Dockerfile` contains:

```dockerfile
FROM mysql:5.7

EXPOSE 3306
```

This uses the official MySQL 5.7 image as its base and exposes the standard MySQL port, `3306`.

### Prerequisites

- Docker Desktop installed and running.
- MySQL Workbench (optional, for running queries through a graphical interface).
- Authorized access to the project database schema and data.

### 1. Open the project folder

Open a terminal in the folder containing the `Dockerfile`.

### 2. Build the Docker image

```bash
docker build -t medical-data-history:latest .
```

### 3. Run a MySQL container

```bash
docker run --name medical-data-history-db \
  -e MYSQL_ROOT_PASSWORD=ChangeThisStrongPassword \
  -e MYSQL_DATABASE=project_medical_data_history \
  -p 3306:3306 \
  -d medical-data-history:latest
```

Replace `ChangeThisStrongPassword` with a strong local password. Do not commit real passwords, credentials, or `.env` files to GitHub.

The `MYSQL_DATABASE` environment variable creates the database if it does not already exist. **It does not create the project tables or insert patient records.** The schema and data must be imported separately from an authorized SQL setup file.

### 4. Check the container

```bash
docker ps
docker logs medical-data-history-db
```

### 5. Connect using MySQL Workbench

Use the following connection settings:

- **Hostname:** `127.0.0.1`
- **Port:** `3306`
- **Username:** `root`
- **Password:** The password supplied to `MYSQL_ROOT_PASSWORD`

After importing the authorized schema and data, select the project database and run the query script:

```sql
USE project_medical_data_history;
```

Then open `PRCE-001_Medical_Data_History.sql` in MySQL Workbench and execute the required queries.

### 6. Stop and remove the container

```bash
docker stop medical-data-history-db
docker rm medical-data-history-db
```

To remove the image as well:

```bash
docker rmi medical-data-history:latest
```

> **Version note:** This project uses MySQL 5.7 to match the supplied Dockerfile and report. MySQL 5.7 is an older release. Keep it for reproducing this learning project where necessary; for a new production system, choose a currently supported MySQL release and validate compatibility first.

## Challenges and Solutions Documented

### 1. UPDATE permission denied

The report records MySQL Error 1142 when attempting:

```sql
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;
```

The database account did not have permission to perform the update. The report states that administrator/trainer authorization is required.

The script also includes `COALESCE(allergies, 'NKA')` to display `NKA` when the stored value is `NULL`. This is a display-only alternative; it does **not** update the stored table values. Do not describe Task 5 as successfully updated unless the database change is later authorized and verified.

### 2. MySQL 5.7 compatibility

The report explains that recursive CTEs are not supported in MySQL 5.7. The day-of-month query therefore uses a derived table built with `UNION ALL` for day numbers 1 through 31, then a `LEFT JOIN` to admissions.

### 3. Result verification

The report asks for actual MySQL Workbench result screenshots and explicitly avoids inventing result counts. The Word report contains 37 embedded images alongside its task descriptions. Review these images in the report to confirm which query outputs they document; the report text itself does not record numerical result counts.

## Screenshots

The `Screenshots/` folder contains evidence images for the Dockerfile, project folder, successful image build, Docker images, and container listing. These document the Docker setup shown in the project archive.

## How to Use the SQL File

1. Start the MySQL container or connect to the authorized MySQL 5.7 server.
2. Make sure the database schema and data are available.
3. Open `PRCE-001_Medical_Data_History.sql` in MySQL Workbench.
4. Confirm the database name in the `USE` statement.
5. Execute the queries individually or by section.
6. Verify the output in the result grid.
7. Add genuine result screenshots to the project report if required by your course.

## Project Status and Scope

- SQL query script: included.
- Word project report: included.
- Dockerfile: included.
- Docker evidence screenshots: included.
- Database schema and patient data: **not included in the supplied archive**.
- Embedded images in the Word report: **37** (1600 × 900 each); verify each image against its task before relying on it as evidence.
- Task 5 update: **blocked by database permissions**, according to the report.

## Disclaimer

This is an educational SQL and Docker project. It is not a clinical application and must not be used to make medical decisions. Use only authorized, appropriately protected data. Do not publish real patient information, credentials, or other confidential material in a public repository.

## Author

**Divya Sri**

---

*Project documentation prepared from the files supplied in the project archive. Database setup details and query outcomes should be updated only after they are verified in the actual MySQL environment.*
