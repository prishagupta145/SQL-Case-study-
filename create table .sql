CREATE TABLE Dim_Patient (
  PatientID VARCHAR(20) PRIMARY KEY,
  FirstName VARCHAR(50),
  LastName VARCHAR(50),
  Gender VARCHAR(10),
  DOB DATE,
  CityStateCountry VARCHAR(150)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Dim_Doctor (
  DoctorID VARCHAR(20) PRIMARY KEY,
  FirstName VARCHAR(50),
  LastName VARCHAR(50),
  Gender VARCHAR(10),
  ExperienceYears INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Dim_Department (
  DepartmentID VARCHAR(20) PRIMARY KEY,
  DepartmentName VARCHAR(100),
  DepartmentCategory VARCHAR(100),
  Specialization VARCHAR(100),
  HOD VARCHAR(30)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Dim_Diagnosis (
  DiagnosisID VARCHAR(20) PRIMARY KEY,
  DiagnosisName VARCHAR(200)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Dim_Treatment (
  TreatmentID VARCHAR(20) PRIMARY KEY,
  TreatmentName VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Dim_PaymentMethod (
  PaymentMethodID VARCHAR(20) PRIMARY KEY,
  PaymentMethod VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE PatientVisits_2020_2021 (
  VisitID VARCHAR(20) PRIMARY KEY,
  PatientID VARCHAR(20),
  DoctorID VARCHAR(20),
  DepartmentID VARCHAR(20),
  DiagnosisID VARCHAR(20),
  TreatmentID VARCHAR(20),
  PaymentMethodID VARCHAR(20),
  VisitDate DATE,
  VisitTime TIME,
  DischargeDate DATE,
  BillAmount DECIMAL(18,2),
  InsuranceAmount DECIMAL(18,2),
  SatisfactionScore INT,
  WaitTimeMinutes INT,
  CONSTRAINT fk_pv_20_21_patient FOREIGN KEY (PatientID) REFERENCES Dim_Patient(PatientID),
  CONSTRAINT fk_pv_20_21_doctor FOREIGN KEY (DoctorID) REFERENCES Dim_Doctor(DoctorID),
  CONSTRAINT fk_pv_20_21_dept FOREIGN KEY (DepartmentID) REFERENCES Dim_Department(DepartmentID),
  CONSTRAINT fk_pv_20_21_diag FOREIGN KEY (DiagnosisID) REFERENCES Dim_Diagnosis(DiagnosisID),
  CONSTRAINT fk_pv_20_21_treat FOREIGN KEY (TreatmentID) REFERENCES Dim_Treatment(TreatmentID),
  CONSTRAINT fk_pv_20_21_pay FOREIGN KEY (PaymentMethodID) REFERENCES Dim_PaymentMethod(PaymentMethodID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE PatientVisits_2022_2023 (
  VisitID VARCHAR(20) PRIMARY KEY,
  PatientID VARCHAR(20),
  DoctorID VARCHAR(20),
  DepartmentID VARCHAR(20),
  DiagnosisID VARCHAR(20),
  TreatmentID VARCHAR(20),
  PaymentMethodID VARCHAR(20),
  VisitDate DATE,
  VisitTime TIME,
  DischargeDate DATE,
  BillAmount DECIMAL(18,2),
  InsuranceAmount DECIMAL(18,2),
  SatisfactionScore INT,
  WaitTimeMinutes INT,
  CONSTRAINT fk_pv_22_23_patient FOREIGN KEY (PatientID) REFERENCES Dim_Patient(PatientID),
  CONSTRAINT fk_pv_22_23_doctor FOREIGN KEY (DoctorID) REFERENCES Dim_Doctor(DoctorID),
  CONSTRAINT fk_pv_22_23_dept FOREIGN KEY (DepartmentID) REFERENCES Dim_Department(DepartmentID),
  CONSTRAINT fk_pv_22_23_diag FOREIGN KEY (DiagnosisID) REFERENCES Dim_Diagnosis(DiagnosisID),
  CONSTRAINT fk_pv_22_23_treat FOREIGN KEY (TreatmentID) REFERENCES Dim_Treatment(TreatmentID),
  CONSTRAINT fk_pv_22_23_pay FOREIGN KEY (PaymentMethodID) REFERENCES Dim_PaymentMethod(PaymentMethodID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE PatientVisits_2024 (
  VisitID VARCHAR(20) PRIMARY KEY,
  PatientID VARCHAR(20),
  DoctorID VARCHAR(20),
  DepartmentID VARCHAR(20),
  DiagnosisID VARCHAR(20),
  TreatmentID VARCHAR(20),
  PaymentMethodID VARCHAR(20),
  VisitDate DATE,
  VisitTime TIME,
  DischargeDate DATE,
  BillAmount DECIMAL(18,2),
  InsuranceAmount DECIMAL(18,2),
  SatisfactionScore INT,
  WaitTimeMinutes INT,
  CONSTRAINT fk_pv_24_patient FOREIGN KEY (PatientID) REFERENCES Dim_Patient(PatientID),
  CONSTRAINT fk_pv_24_doctor FOREIGN KEY (DoctorID) REFERENCES Dim_Doctor(DoctorID),
  CONSTRAINT fk_pv_24_dept FOREIGN KEY (DepartmentID) REFERENCES Dim_Department(DepartmentID),
  CONSTRAINT fk_pv_24_diag FOREIGN KEY (DiagnosisID) REFERENCES Dim_Diagnosis(DiagnosisID),
  CONSTRAINT fk_pv_24_treat FOREIGN KEY (TreatmentID) REFERENCES Dim_Treatment(TreatmentID),
  CONSTRAINT fk_pv_24_pay FOREIGN KEY (PaymentMethodID) REFERENCES Dim_PaymentMethod(PaymentMethodID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE PatientVisits_2025 (
  VisitID VARCHAR(20) PRIMARY KEY,
  PatientID VARCHAR(20),
  DoctorID VARCHAR(20),
  DepartmentID VARCHAR(20),
  DiagnosisID VARCHAR(20),
  TreatmentID VARCHAR(20),
  PaymentMethodID VARCHAR(20),
  VisitDate DATE,
  VisitTime TIME,
  DischargeDate DATE,
  BillAmount DECIMAL(18,2),
  InsuranceAmount DECIMAL(18,2),
  SatisfactionScore INT,
  WaitTimeMinutes INT,
  CONSTRAINT fk_pv_25_patient FOREIGN KEY (PatientID) REFERENCES Dim_Patient(PatientID),
  CONSTRAINT fk_pv_25_doctor FOREIGN KEY (DoctorID) REFERENCES Dim_Doctor(DoctorID),
  CONSTRAINT fk_pv_25_dept FOREIGN KEY (DepartmentID) REFERENCES Dim_Department(DepartmentID),
  CONSTRAINT fk_pv_25_diag FOREIGN KEY (DiagnosisID) REFERENCES Dim_Diagnosis(DiagnosisID),
  CONSTRAINT fk_pv_25_treat FOREIGN KEY (TreatmentID) REFERENCES Dim_Treatment(TreatmentID),
  CONSTRAINT fk_pv_25_pay FOREIGN KEY (PaymentMethodID) REFERENCES Dim_PaymentMethod(PaymentMethodID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
