CREATE TABLE PatientAudit
(
    AuditId INT IDENTITY(1,1),
    PatientName VARCHAR(50),
    ActionDate DATETIME
);
GO

CREATE TRIGGER trPatientInsert
ON Patient
AFTER INSERT
AS
BEGIN
    INSERT INTO PatientAudit
    (
        PatientName,
        ActionDate
    )
    SELECT PatientName,
           GETDATE()
    FROM inserted;
END;
GO

-- Test Trigger

EXEC spInsertPatient
'Teja','M',25,'9000000006','Hyderabad';

SELECT * FROM PatientAudit;