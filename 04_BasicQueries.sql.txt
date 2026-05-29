SELECT PatientName, Age
FROM Patient;

SELECT *
FROM Patient
WHERE Age > 25;

SELECT *
FROM Patient
ORDER BY Age DESC;

SELECT DISTINCT Gender
FROM Patient;

SELECT COUNT(*) AS TotalPatients
FROM Patient;

SELECT COUNT(*) AS FemalePatients
FROM Patient
WHERE Gender='F';