CREATE TABLE Department
(
    DepartmentId INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Doctor
(
    DoctorId INT PRIMARY KEY IDENTITY(101,1),
    DoctorName VARCHAR(50) NOT NULL,
    Gender CHAR(1) CHECK(Gender IN ('M','F')),
    Phone VARCHAR(10) UNIQUE,
    DepartmentId INT,
    FOREIGN KEY(DepartmentId)
    REFERENCES Department(DepartmentId)
);

CREATE TABLE Patient
(
    PatientId INT PRIMARY KEY IDENTITY(201,1),
    PatientName VARCHAR(50) NOT NULL,
    Gender CHAR(1) CHECK(Gender IN ('M','F')),
    Age INT CHECK(Age > 0),
    Phone VARCHAR(10) UNIQUE,
    Address VARCHAR(100) NOT NULL
);

CREATE TABLE Appointment
(
    AppointmentId INT PRIMARY KEY IDENTITY(301,1),
    PatientId INT NOT NULL,
    DoctorId INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    Status VARCHAR(20) DEFAULT 'Scheduled',

    FOREIGN KEY(PatientId)
    REFERENCES Patient(PatientId),

    FOREIGN KEY(DoctorId)
    REFERENCES Doctor(DoctorId)
);

CREATE TABLE Billing
(
    BillId INT PRIMARY KEY IDENTITY(401,1),
    PatientId INT NOT NULL,
    Amount DECIMAL(10,2) CHECK(Amount > 0),
    BillDate DATE DEFAULT GETDATE(),

    FOREIGN KEY(PatientId)
    REFERENCES Patient(PatientId)
);