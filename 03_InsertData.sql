INSERT INTO Department(DepartmentName)
VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('ENT'),
('General Medicine');

INSERT INTO Doctor
(
    DoctorName,
    Gender,
    Phone,
    DepartmentId
)
VALUES
('Dr.Ramesh','M','9876543210',1),
('Dr.Priya','F','9876543211',2),
('Dr.Ajay','M','9876543212',3),
('Dr.Kavya','F','9876543213',4),
('Dr.Rohit','M','9876543214',5);

INSERT INTO Patient
(
    PatientName,
    Gender,
    Age,
    Phone,
    Address
)
VALUES
('Raju','M',24,'9000000001','Hyderabad'),
('Sita','F',22,'9000000002','Warangal'),
('Kiran','M',28,'9000000003','Vijayawada'),
('Anjali','F',30,'9000000004','Guntur'),
('Rahul','M',35,'9000000005','Nizamabad');

INSERT INTO Appointment
(
    PatientId,
    DoctorId,
    AppointmentDate
)
VALUES
(201,101,'2026-06-01'),
(202,102,'2026-06-02'),
(203,103,'2026-06-03'),
(204,104,'2026-06-04'),
(205,105,'2026-06-05');

INSERT INTO Billing
(
    PatientId,
    Amount
)
VALUES
(201,1500),
(202,2500),
(203,3500),
(204,4500),
(205,5500);