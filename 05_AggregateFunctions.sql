SELECT COUNT(*) AS TotalPatients
FROM Patient;

SELECT SUM(Amount) AS TotalRevenue
FROM Billing;

SELECT AVG(Amount) AS AverageBill
FROM Billing;

SELECT MAX(Amount) AS HighestBill
FROM Billing;

SELECT MIN(Amount) AS LowestBill
FROM Billing;

SELECT Gender,
       COUNT(*) AS TotalPatients
FROM Patient
GROUP BY Gender;

SELECT DepartmentId,
       COUNT(*) AS TotalDoctors
FROM Doctor
GROUP BY DepartmentId;

SELECT PatientId,
       SUM(Amount) AS TotalBill
FROM Billing
GROUP BY PatientId
HAVING SUM(Amount) > 3000;