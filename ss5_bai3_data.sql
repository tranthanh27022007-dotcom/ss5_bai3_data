create database bai3ss5;
use bai3ss5;

CREATE TABLE drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(255) NOT NULL,
    status VARCHAR(20), 
    trust_score INT,
    distance_km DECIMAL(5,2) check(distance_km > 0),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO drivers (driver_name, status, trust_score, distance_km) VALUES
('Tài xế A', 'AVAILABLE', 90, 1.2),
('Tài xế B', 'AVAILABLE', 85, 1.5),
('Tài xế C', 'AVAILABLE', 88, 1.5),
('Tài xế D', 'BUSY', 95, 0.8),     
('Tài xế E', 'AVAILABLE', 70, 0.5), 
('Tài xế F', 'AVAILABLE', 92, 2.0),
('Tài xế G', 'OFFLINE', 99, 0.3),  
('Tài xế H', 'AVAILABLE', 80, 1.2), 
('Tài xế I', 'AVAILABLE', 78, 1.0), 
('Tài xế J', 'AVAILABLE', 85, 0.8);

SELECT driver_name, trust_score, distance_km
FROM drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= GREATEST(80, -10)
ORDER BY distance_km ASC, trust_score DESC;
