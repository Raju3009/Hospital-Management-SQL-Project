-- Highest Bill

SELECT *
FROM Billing
WHERE Amount =
(
    SELECT MAX(Amount)
    FROM Billing
);

-- Second Highest Bill

SELECT MAX(Amount) AS SecondHighestBill
FROM Billing
WHERE Amount <
(
    SELECT MAX(Amount)
    FROM Billing
);

-- Patient with Highest Bill

SELECT *
FROM Patient
WHERE PatientId =
(
    SELECT PatientId
    FROM Billing
    WHERE Amount =
    (
        SELECT MAX(Amount)
        FROM Billing
    )
);