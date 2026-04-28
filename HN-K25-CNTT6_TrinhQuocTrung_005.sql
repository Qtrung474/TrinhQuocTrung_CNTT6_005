
CREATE DATABASE IF NOT EXISTS QuanLyVuonRau;
USE QuanLyVuonRau;

-- Bảng Zones
CREATE TABLE Zones (
    zone_id VARCHAR(5) PRIMARY KEY,
    zone_name VARCHAR(100) NOT NULL,
    area_square_meters DECIMAL(10,2) NOT NULL,
    light_condition VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL
);

-- Bảng Crops
CREATE TABLE Crops (
    crop_id VARCHAR(5) PRIMARY KEY,
    crop_name VARCHAR(100) NOT NULL UNIQUE,
    growth_time_days INT NOT NULL,
    water_requirement VARCHAR(50) NOT NULL,
    expected_yield DECIMAL(10,2) NOT NULL
);

-- Bảng Planting_Logs
CREATE TABLE Planting_Logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    zone_id VARCHAR(5) NOT NULL,
    crop_id VARCHAR(5) NOT NULL,
    planting_date DATE NOT NULL,
    last_watered DATETIME,
    is_automated BOOLEAN NOT NULL,
    FOREIGN KEY (zone_id) REFERENCES Zones(zone_id),
    FOREIGN KEY (crop_id) REFERENCES Crops(crop_id),
    -- Thêm ràng buộc UNIQUE cho cặp (zone_id, crop_id)
    UNIQUE (zone_id, crop_id)
);

-- Bảng Harvests
CREATE TABLE Harvests (
    harvest_id INT PRIMARY KEY AUTO_INCREMENT,
    log_id INT NOT NULL,
    harvest_date DATE NOT NULL,
    actual_yield DECIMAL(10,2) NOT NULL,
    quality_grade VARCHAR(10) NOT NULL,
    FOREIGN KEY (log_id) REFERENCES Planting_Logs(log_id)
);
-- dữ liệu bảng Zones
INSERT INTO Zones (zone_id, zone_name, area_square_meters, light_condition, status) VALUES
('Z01', 'Khu nhà màng 01', 50.5, 'Full Sun', 'Occupied'),
('Z02', 'Khu thủy canh 02', 30.0, 'Partial Shade', 'Occupied'),
('Z03', 'Vườn rau gia vị', 15.0, 'Full Sun', 'Available'),
('Z04', 'Nhà kính trung tâm', 100.0, 'Full Sun', 'Occupied'),
('Z05', 'Khu thực nghiệm', 25.0, 'Shade', 'Maintenance');

--  dữ liệu bảng Crops
INSERT INTO Crops (crop_id, crop_name, growth_time_days, water_requirement, expected_yield) VALUES
('C01', 'Xà lách thủy tinh', 45, 'High', 2.5),
('C02', 'Cà chua Cherry', 90, 'Medium', 5.0),
('C03', 'Cải bó xôi', 35, 'High', 1.8),
('C04', 'Dưa lưới Nhật', 85, 'Medium', 4.0),
('C05', 'Ớt chuông', 110, 'Medium', 3.5);

--  dữ liệu bảng Planting_Logs
INSERT INTO Planting_Logs (log_id, zone_id, crop_id, planting_date, last_watered, is_automated) VALUES
(1, 'Z01', 'C02', '2025-10-01', '2025-11-10 08:00:00', 1),
(2, 'Z02', 'C01', '2025-11-05', '2025-11-10 17:30:00', 1),
(3, 'Z01', 'C03', '2025-11-08', NULL, 0),
(4, 'Z04', 'C04', '2025-09-15', '2025-11-11 09:00:00', 1),
(5, 'Z04', 'C05', '2025-11-01', '2025-11-11 10:00:00', 1);

--  dữ liệu bảng Harvests

INSERT INTO Harvests (harvest_id, log_id, harvest_date, actual_yield, quality_grade) VALUES
(1, 1, '2025-12-30', 250.0, 'A'),
(2, 4, '2025-12-10', 380.5, 'A'),
(3, 3, '2025-11-25', 65.0, 'B'), 
(4, 2, '2025-12-20', 0.0, 'C');

-- câu 4
UPDATE Crops 
SET expected_yield = expected_yield * 1.10 
WHERE crop_id = 'C01';

-- câu 5
UPDATE Zones 
SET status = 'Maintenance' 
WHERE zone_id = 'Z03';

-- câu 6
DELETE FROM Harvests 
WHERE actual_yield = 0 OR quality_grade = 'C';

-- câu 7
ALTER TABLE Zones 
ADD CONSTRAINT chk_area CHECK (area_square_meters > 0);

-- câu 8
ALTER TABLE Planting_Logs 
ALTER COLUMN is_automated SET DEFAULT 1;

-- câu 9
ALTER TABLE Crops 
ADD fertilizer_type VARCHAR(50);

-- Phần 2

-- câu 10
SELECT * FROM Crops 
WHERE growth_time_days < 50;

-- Câu 11
SELECT zone_name, area_square_meters 
FROM Zones 
WHERE light_condition = 'Full Sun';

-- Câu 12
SELECT crop_name, expected_yield 
FROM Crops 
ORDER BY expected_yield DESC;
-- Câu 13
SELECT * FROM Planting_Logs 
ORDER BY planting_date DESC 
LIMIT 3;

-- Câu 14
SELECT zone_name, status 
FROM Zones 
ORDER BY zone_id 
LIMIT 2 OFFSET 1;

-- Câu 15

UPDATE Planting_Logs 
SET last_watered = NOW() 
WHERE is_automated = 1;

-- câu 16
UPDATE Crops 
SET crop_name = UPPER(crop_name);

-- câu 17
DELETE FROM Harvests 
WHERE log_id IN (
    SELECT log_id FROM Planting_Logs 
    WHERE zone_id IN (SELECT zone_id FROM Zones WHERE status = 'Maintenance')
);


DELETE FROM Planting_Logs 
WHERE zone_id IN (SELECT zone_id FROM Zones WHERE status = 'Maintenance');


DELETE FROM Zones 
WHERE status = 'Maintenance';