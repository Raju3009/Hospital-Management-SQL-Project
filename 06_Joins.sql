-- INNER JOIN

SELECT p.PatientName,
       d.DoctorName,
       a.AppointmentDate
FROM Appointment a
INNER JOIN Patient p
ON a.PatientId = p.PatientId
INNER JOIN Doctor d
ON a.DoctorId = d.DoctorId;

-- Doctor and Department

SELECT d.DoctorName,
       dp.DepartmentName
FROM Doctor d
INNER JOIN Department dp
ON d.DepartmentId = dp.DepartmentId;

-- LEFT JOIN

SELECT p.PatientName,
       a.AppointmentDate
FROM Patient p
LEFT JOIN Appointment a
ON p.PatientId = a.PatientId;

-- RIGHT JOIN

SELECT p.PatientName,
       a.AppointmentDate
FROM Patient p
RIGHT JOIN Appointment a
ON p.PatientId = a.PatientId;

-- FULL JOIN

SELECT p.PatientName,
       a.AppointmentDate
FROM Patient p
FULL JOIN Appointment a
ON p.PatientId = a.PatientId;

-- CROSS JOIN

SELECT p.PatientName,
       d.DoctorName
FROM Patient p
CROSS JOIN Doctor d;