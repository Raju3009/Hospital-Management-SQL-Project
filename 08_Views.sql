CREATE VIEW vPatientAppointments
AS
SELECT p.PatientName,
       d.DoctorName,
       a.AppointmentDate,
       a.Status
FROM Appointment a
INNER JOIN Patient p
ON a.PatientId = p.PatientId
INNER JOIN Doctor d
ON a.DoctorId = d.DoctorId;

SELECT * FROM vPatientAppointments;