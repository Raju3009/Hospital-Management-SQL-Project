-- Insert Patient

CREATE PROCEDURE spInsertPatient
    @PatientName VARCHAR(50),
    @Gender CHAR(1),
    @Age INT,
    @Phone VARCHAR(10),
    @Address VARCHAR(100)
AS
BEGIN
    INSERT INTO Patient
    (
        PatientName,
        Gender,
        Age,
        Phone,
        Address
    )
    VALUES
    (
        @PatientName,
        @Gender,
        @Age,
        @Phone,
        @Address
    );
END;
GO

-- Get All Patients

CREATE PROCEDURE spGetPatients
AS
BEGIN
    SELECT * FROM Patient;
END;
GO

-- Update Patient

CREATE PROCEDURE spUpdatePatient
    @PatientId INT,
    @PatientName VARCHAR(50)
AS
BEGIN
    UPDATE Patient
    SET PatientName = @PatientName
    WHERE PatientId = @PatientId;
END;
GO

-- Delete Patient

CREATE PROCEDURE spDeletePatient
    @PatientId INT
AS
BEGIN
    DELETE FROM Patient
    WHERE PatientId = @PatientId;
END;
GO