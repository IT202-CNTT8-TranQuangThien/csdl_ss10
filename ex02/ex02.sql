
CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    START TRANSACTION; 
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
    COMMIT;
END //
DELIMITER ;

CALL SeedPatients();

SELECT * FROM Patients WHERE Phone = '090250000';

EXPLAIN SELECT * FROM Patients WHERE Phone = '090250000';

CREATE INDEX idx_phone ON Patients(Phone);

SELECT * FROM Patients WHERE Phone = '090250000';

EXPLAIN SELECT * FROM Patients WHERE Phone = '090250000';

DELIMITER //
CREATE PROCEDURE TestInsertSpeed()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET @start_time = NOW(6);
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('New Patient', '0123456789', 30, 'Hanoi');
        SET i = i + 1;
    END WHILE;
    SET @end_time = NOW(6);
    SELECT TIMEDIFF(@end_time, @start_time) AS Execution_Time;
END //  
DELIMITER ;
