--DROP DATABASE IF ALREADY EXISTS
DROP DATABASE IF EXISTS Hospital_Data;
--CREATE DATABASE
CREATE DATABASE Hospital;
--CREATE TABLE
CREATE TABLE Hospital_Data(
Hospital_Name	VARCHAR(100),
Location	VARCHAR(100),
Department	VARCHAR(100),
Doctors_Count	INT,
Patients_Count	INT,
Admission_Date	DATE,
Discharge_Date	DATE,
Medical_Expenses	NUMERIC(10,2)
);
SELECT * FROM Hospital_Data;

--Q1. Write an SQL query to find the total number of patients across all hospitals.
SELECT SUM(patients_count) AS Total_Patients
FROM Hospital_Data;

--Q2. Retrieve the average count of doctors available in each hospital.
SELECT DISTINCT(hospital_name), AVG(doctors_count)
FROM Hospital_data
GROUP BY hospital_name;

--Q3. Find the top 3 hospital departments that have the highest number of patients. 
SELECT department, SUM(patients_count) AS total_patients
FROM Hospital_data
GROUP BY department
ORDER BY total_patients DESC
LIMIT 3;

--Q4. Identify the hospital that recorded the highest medical expenses.
SELECT hospital_name, SUM(medical_expenses) AS total_expenses
FROM Hospital_data
GROUP BY hospital_name
ORDER BY total_expenses DESC
LIMIT 1;

--Q5. Calculate the average medical expenses per day for each hospital.
SELECT 
hospital_name, admission_date,
AVG(medical_expenses) AS avg_daily_expense
FROM Hospital_data
GROUP BY hospital_name, admission_date
ORDER BY hospital_name;

--Q6. Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date.
SELECT * FROM Hospital_data;
SELECT hospital_name,department,
(discharge_date - admission_date) AS date_diff
FROM hospital_data
ORDER BY date_diff DESC
LIMIT 1;
--NOTE : THE QUESTION IS SOMEWHERE WRONG BECAUSE THERE IS NO COLUMN NAMED AS PATIENT NAME SO DO I SUPPOSE TO FIND OUT.

--Q7.Count the total number of patients treated in each city.
SELECT location, SUM(patients_count) AS Total_patients
FROM Hospital_data
GROUP BY location;

--Q8. Calculate the average number of days patients spend in each department.
SELECT department, AVG(discharge_date - admission_date) AS Total_days_spend
FROM Hospital_data
GROUP BY department;

--Q9. Find the department with the least number of patients. 
SELECT department, COUNT(*) AS number_of_patients
FROM Hospital_data
GROUP BY department
ORDER BY number_of_patients ASC
LIMIT 1;

--Q10. Group the data by month and calculate the total medical expenses for each month. 
SELECT EXTRACT(MONTH FROM admission_date) AS month,
SUM(medical_expenses) AS total_expenses
FROM hospital_data
GROUP BY month
ORDER BY month;


