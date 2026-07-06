CREATE DATABASE TrakindoDB;
USE TrakindoDB;

CREATE Table Karyawan (
    NIK VARCHAR(20) PRIMARY KEY,
    Nama VARCHAR(100) NOT NULL,
    Posisi VARCHAR(100) NOT NULL, 
    GolonganDarah VARCHAR(5),
    KontakDarurat VARCHAR(20),
    StatusSIO VARCHAR (50)
);

-- Insert Dummy Data
INSERT INTO Karyawan (NIK, Nama, Posisi, GolonganDarah, KontakDarurat, StatusSIO) 
VALUES
('TRK-1001', 'Budi Santoso', 'Heavy Equipment Operator', 'O', '08123456789', 'Aktif - Excavator'),
('TRK-1002', 'Agus Prayitno', 'HSE Officer', 'AB', '0987654321', 'N/A');

-- Buat Stored Procedure
DELIMITER //
CREATE PROCEDURE sp_GetKaryawanByNIK (IN p_NIK VARCHAR(20))
BEGIN
    SELECT NIK, Nama, Posisi, GolonganDarah, KontakDarurat, StatusSIO
    FROM Karyawan 
    WHERE NIK = p_NIK;
END //
DELIMITER ;