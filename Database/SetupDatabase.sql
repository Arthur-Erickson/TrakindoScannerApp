-- 1. Buat Tabel Baru Sesuai File Excel
CREATE TABLE EmployeeLicenses (
    IdNo VARCHAR(50),
    FullName VARCHAR(150),
    Department VARCHAR(100),
    Section VARCHAR(100),
    LicenseCode VARCHAR(50),
    LicenseDescription VARCHAR(255),
    AreaDescription VARCHAR(255),
    IssueDate DATE,
    ExpiryDate DATE,
    Status VARCHAR(50),
    Authority VARCHAR(50),
    KimperNo VARCHAR(100),
    Jabatan VARCHAR(100)
);
 
GO
 
-- 2. Buat Stored Procedure (Tanpa menggunakan DELIMITER yang bikin error)
CREATE PROCEDURE sp_GetLicensesByScan
    @SearchTerm VARCHAR(100)
AS
BEGIN
    SELECT
        IdNo, FullName, Department, Section, LicenseCode,
        LicenseDescription, AreaDescription, IssueDate,
        ExpiryDate, Status, Authority, KimperNo, Jabatan
    FROM
        EmployeeLicenses
    WHERE
        IdNo = @SearchTerm OR KimperNo = @SearchTerm;
END;