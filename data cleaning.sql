SELECT * FROM company_db.Dim_Patient ;
-- Data Cleaning (Patient Table)
-- Data Cleaning (Patient Table)
-- Remove patient rows where FirstName is missing
-- Standardize FirstName and LastName to proper case and create a new FullName column
-- Gender values should be either Male or Female
-- Split CityStateCountry into City, State, and Country columns --

CREATE TABLE DIM_Patient_Clean (
	PatientID varchar(20) PRIMARY KEY,
	FullName varchar(120),
	Gender varchar(10),
	DOB date,
	City varchar(50),
	State varchar(50),
	Country varchar(50)
)
INSERT IGNORE INTO DIM_Patient_Clean (
		PatientID, FullName, Gender, DOB, City, State, Country
	)

SELECT 
    p.PatientID,
    CONCAT(
        UPPER(LEFT(TRIM(p.FirstName), 1)),
        LOWER(SUBSTRING(TRIM(p.FirstName), 2)),
        ' ',
        UPPER(LEFT(TRIM(p.LastName), 1)),
        LOWER(SUBSTRING(TRIM(p.LastName), 2))
    ) AS FullName,
    CASE 
        WHEN p.Gender = 'M' THEN 'Male'
        WHEN p.Gender = 'F' THEN 'Female'
        ELSE p.Gender
    END AS Gender,
    p.DOB,
    TRIM(SUBSTRING_INDEX(p.citystatecountry, ',', 1)) AS City,
    TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(p.citystatecountry, ',', 2), ',', -1)) AS State,
    TRIM(SUBSTRING_INDEX(p.citystatecountry, ',', -1)) AS Country
FROM Dim_Patient as p
WHERE p.FirstName IS NOT NULL;
SELECT *
FROM DIM_Patient_Clean;

SELECT *
FROM Dim_Department; 

-- Data Cleaning (Department Table)
-- Remove departments where DepartmentCategory is missing
-- Drop HOD and DepartmentName columns
-- Use Specialization as DepartmentName column

CREATE TABLE DIM_Department_Clean (
	DepartmentID Varchar(20) Primary Key,
	DepartmentName Varchar(100),
	DepartmentCategory Varchar(100)
	)
	
INSERT IGNORE INTO DIM_Department_Clean (
    DepartmentID, DepartmentName, DepartmentCategory
)
SELECT 
    d.DepartmentID, 
    d.Specialization AS DepartmentName, 
    d.DepartmentCategory
FROM DIM_Department d
WHERE d.DepartmentCategory IS NOT NULL;
USE company_db;
SET FOREIGN_KEY_CHECKS = 0;

SELECT *
FROM DIM_Department_Clean ;

SELECT * 
FROM PatientVisits_2020_2021;
SELECT *
FROM PatientVisits_2022_2023;
SELECT *
FROM PatientVisits_2024;
SELECT *
FROM PatientVisits_2025;

-- Data Cleaning (Patient Visits Table)
-- Merge all yearly visit tables (2020–2025) into one consolidated PatientVisits table


INSERT IGNORE INTO PatientVisits (
  VisitID, PatientID, DoctorID, DepartmentID, DiagnosisID, TreatmentID,
  PaymentMethodID, VisitDate, VisitTime, DischargeDate,
  BillAmount, InsuranceAmount, SatisfactionScore, WaitTimeMinutes)

  SELECT
  VisitID, PatientID, DoctorID, DepartmentID, DiagnosisID, TreatmentID,
  PaymentMethodID, VisitDate, VisitTime, DischargeDate,
  BillAmount, InsuranceAmount, SatisfactionScore, WaitTimeMinutes
FROM PatientVisits_2020_2021

UNION ALL

SELECT
  VisitID, PatientID, DoctorID, DepartmentID, DiagnosisID, TreatmentID,
  PaymentMethodID, VisitDate, VisitTime, DischargeDate,
  BillAmount, InsuranceAmount, SatisfactionScore, WaitTimeMinutes
FROM PatientVisits_2022_2023

UNION ALL

SELECT
  VisitID, PatientID, DoctorID, DepartmentID, DiagnosisID, TreatmentID,
  PaymentMethodID, VisitDate, VisitTime, DischargeDate,
  BillAmount, InsuranceAmount, SatisfactionScore, WaitTimeMinutes
FROM PatientVisits_2024

UNION ALL

SELECT
  VisitID, PatientID, DoctorID, DepartmentID, DiagnosisID, TreatmentID,
  PaymentMethodID, VisitDate, VisitTime, DischargeDate,
  BillAmount, InsuranceAmount, SatisfactionScore, WaitTimeMinutes
FROM PatientVisits_2025;
SET FOREIGN_KEY_CHECKS = 1;
SELECT *
from company_db.PatientVisits ;
