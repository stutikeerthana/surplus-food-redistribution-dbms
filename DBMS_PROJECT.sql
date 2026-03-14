-- ============================================================
-- Surplus Food Redistribution System 
-- ============================================================

-- 0) Create Project Database
DROP DATABASE IF EXISTS dbms_surplus_food;
CREATE DATABASE dbms_surplus_food;
USE dbms_surplus_food;

-- 1) Drop existing tables
DROP TABLE IF EXISTS Delivery;
DROP TABLE IF EXISTS Food_Item;
DROP TABLE IF EXISTS NGO;
DROP TABLE IF EXISTS Donor;

-- 2) Donor Table
CREATE TABLE Donor (
  donor_id   INT AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(120) NOT NULL,
  phone      VARCHAR(20),
  email      VARCHAR(128),
  city       VARCHAR(64) NOT NULL,
  address    VARCHAR(255),
  lat        DECIMAL(9,6),
  lon        DECIMAL(9,6)
);

-- 3) NGO Table
CREATE TABLE NGO (
  ngo_id     INT AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(120) NOT NULL,
  phone      VARCHAR(20),
  email      VARCHAR(128),
  city       VARCHAR(64) NOT NULL,
  address    VARCHAR(255),
  capacity   INT NOT NULL DEFAULT 5,
  lat        DECIMAL(9,6),
  lon        DECIMAL(9,6),
  status     VARCHAR(24) NOT NULL DEFAULT 'active'
);

-- 4) Food Item Table
CREATE TABLE Food_Item (
  item_id     INT AUTO_INCREMENT PRIMARY KEY,
  donor_id    INT NOT NULL,
  name        VARCHAR(120) NOT NULL,
  qty         INT NOT NULL DEFAULT 1,
  expiry_date DATE,
  status      VARCHAR(24) NOT NULL DEFAULT 'available',
  created_at  DATETIME NOT NULL DEFAULT NOW(),
  FOREIGN KEY (donor_id) REFERENCES Donor(donor_id) ON DELETE CASCADE
);

-- 5) Delivery Table
CREATE TABLE Delivery (
  delivery_id   INT AUTO_INCREMENT PRIMARY KEY,
  item_id       INT NOT NULL,
  ngo_id        INT NOT NULL,
  donor_id      INT NOT NULL,
  pickup_time   DATETIME,
  delivery_time DATETIME,
  status        VARCHAR(24) NOT NULL DEFAULT 'pending',
  created_at    DATETIME NOT NULL DEFAULT NOW(),
  FOREIGN KEY (item_id) REFERENCES Food_Item(item_id) ON DELETE CASCADE,
  FOREIGN KEY (ngo_id) REFERENCES NGO(ngo_id) ON DELETE CASCADE,
  FOREIGN KEY (donor_id) REFERENCES Donor(donor_id) ON DELETE CASCADE
);

-- ============================================================
-- 10) Indexes (Drop-If-Exists Logic)
-- ============================================================

-- donor.city index
SET @c := (SELECT COUNT(*) FROM information_schema.statistics
           WHERE table_schema = DATABASE() AND table_name='Donor' AND index_name='idx_donor_city');
SET @s := IF(@c>0,'DROP INDEX idx_donor_city ON Donor;','SELECT "no idx_donor_city";');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
CREATE INDEX idx_donor_city ON Donor(city);

-- ngo.city index
SET @c := (SELECT COUNT(*) FROM information_schema.statistics
           WHERE table_schema = DATABASE() AND table_name='NGO' AND index_name='idx_ngo_city');
SET @s := IF(@c>0,'DROP INDEX idx_ngo_city ON NGO;','SELECT "no idx_ngo_city";');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
CREATE INDEX idx_ngo_city ON NGO(city);

-- food.status index
SET @c := (SELECT COUNT(*) FROM information_schema.statistics
           WHERE table_schema = DATABASE() AND table_name='Food_Item' AND index_name='idx_food_status');
SET @s := IF(@c>0,'DROP INDEX idx_food_status ON Food_Item;','SELECT "no idx_food_status";');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
CREATE INDEX idx_food_status ON Food_Item(status);

-- food.expiry index
SET @c := (SELECT COUNT(*) FROM information_schema.statistics
           WHERE table_schema = DATABASE() AND table_name='Food_Item' AND index_name='idx_food_expiry');
SET @s := IF(@c>0,'DROP INDEX idx_food_expiry ON Food_Item;','SELECT "no idx_food_expiry";');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
CREATE INDEX idx_food_expiry ON Food_Item(expiry_date);

-- delivery.status index
SET @c := (SELECT COUNT(*) FROM information_schema.statistics
           WHERE table_schema = DATABASE() AND table_name='Delivery' AND index_name='idx_delivery_status');
SET @s := IF(@c>0,'DROP INDEX idx_delivery_status ON Delivery;','SELECT "no idx_delivery_status";');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
CREATE INDEX idx_delivery_status ON Delivery(status);

-- delivery.ngo index
SET @c := (SELECT COUNT(*) FROM information_schema.statistics
           WHERE table_schema = DATABASE() AND table_name='Delivery' AND index_name='idx_delivery_ngo');
SET @s := IF(@c>0,'DROP INDEX idx_delivery_ngo ON Delivery;','SELECT "no idx_delivery_ngo";');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
CREATE INDEX idx_delivery_ngo ON Delivery(ngo_id);

-- composite index: donor + created_at
SET @c := (SELECT COUNT(*) FROM information_schema.statistics
           WHERE table_schema = DATABASE() AND table_name='Food_Item' AND index_name='idx_food_donor_created');
SET @s := IF(@c>0,'DROP INDEX idx_food_donor_created ON Food_Item;','SELECT "no idx_food_donor_created";');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
CREATE INDEX idx_food_donor_created ON Food_Item(donor_id, created_at);

-- ============================================================
-- 11) VIEWS
-- ============================================================

CREATE OR REPLACE VIEW view_today_donations AS
SELECT f.item_id, f.name, f.qty, f.status, f.expiry_date,
       d.name AS donor_name, f.created_at
FROM Food_Item f
JOIN Donor d ON f.donor_id = d.donor_id
WHERE DATE(f.created_at) = CURDATE();

CREATE OR REPLACE VIEW view_available_food AS
SELECT f.item_id, f.name, f.qty, f.expiry_date, f.status,
       d.name AS donor_name, d.city
FROM Food_Item f
JOIN Donor d ON f.donor_id = d.donor_id
WHERE f.status = 'available' AND (f.expiry_date IS NULL OR f.expiry_date >= CURDATE());

-- ============================================================
-- 12) STORED PROCEDURES (Basic + Geo)
-- ============================================================

DROP PROCEDURE IF EXISTS assign_nearest_ngo_basic;
DELIMITER $$
CREATE PROCEDURE assign_nearest_ngo_basic(IN in_item_id INT)
BEGIN
  DECLARE v_donor INT;
  DECLARE v_city VARCHAR(100);
  DECLARE v_ngo INT;

  IF (SELECT COUNT(*) FROM Food_Item WHERE item_id=in_item_id)=0 THEN
    SELECT 'ERR_ITEM_NOT_FOUND' AS msg;
  ELSE
    SELECT donor_id INTO v_donor FROM Food_Item WHERE item_id=in_item_id;
    SELECT city INTO v_city FROM Donor WHERE donor_id=v_donor;

    SELECT n.ngo_id INTO v_ngo
    FROM NGO n
    LEFT JOIN (
      SELECT ngo_id, COUNT(*) AS ct FROM Delivery
      WHERE status IN ('pending','picked')
      GROUP BY ngo_id
    ) x ON n.ngo_id=x.ngo_id
    WHERE n.city=v_city AND (n.capacity - COALESCE(x.ct,0)) > 0
    ORDER BY (n.capacity - COALESCE(x.ct,0)) DESC
    LIMIT 1;

    IF v_ngo IS NULL THEN
      SELECT 'NO_NGO_AVAILABLE' AS msg;
    ELSE
      START TRANSACTION;
        INSERT INTO Delivery(item_id, ngo_id, donor_id, status)
        VALUES(in_item_id, v_ngo, v_donor, 'pending');
        UPDATE Food_Item SET status='donated' WHERE item_id=in_item_id;
      COMMIT;
      SELECT 'ASSIGNED' AS msg, v_ngo AS assigned_ngo;
    END IF;
  END IF;
END$$
DELIMITER ;

-- ============================================================
-- 13) TEN REQUIRED SQL QUERIES
-- ============================================================

-- Query 1: List all donors
SELECT donor_id, name, city FROM Donor ORDER BY name;

-- Query 2: List available food items with donor details
SELECT f.item_id, f.name, f.qty, d.name AS donor_name
FROM Food_Item f
JOIN Donor d ON f.donor_id = d.donor_id
WHERE f.status='available';

-- Query 3: NGOs in the same city as donor 1
SELECT n.ngo_id, n.name, n.capacity
FROM NGO n
JOIN Donor d ON n.city=d.city
WHERE d.donor_id=1;

-- Query 4: Delivered orders with full info
SELECT del.delivery_id, del.status, f.name AS item, n.name AS ngo
FROM Delivery del
JOIN Food_Item f ON del.item_id=f.item_id
JOIN NGO n ON del.ngo_id=n.ngo_id
WHERE del.status='delivered';

-- Query 5: Expired food items
SELECT f.item_id, f.name, f.expiry_date
FROM Food_Item f
WHERE f.expiry_date < CURDATE();

-- Query 6: Count total items donated per donor
SELECT d.name, COUNT(f.item_id) AS items_donated
FROM Donor d
LEFT JOIN Food_Item f ON d.donor_id=f.donor_id
GROUP BY d.name;

-- Query 7: NGOs with low remaining capacity
SELECT n.ngo_id, n.name,
       (n.capacity - COALESCE(x.pending_ct,0)) AS remaining_capacity
FROM NGO n
LEFT JOIN (
    SELECT ngo_id, COUNT(*) AS pending_ct
    FROM Delivery
    WHERE status IN ('pending','picked')
    GROUP BY ngo_id
) x ON n.ngo_id=x.ngo_id
WHERE (n.capacity - COALESCE(x.pending_ct,0)) <= 2;

-- Query 8: Items expiring in next 3 days
SELECT item_id, name, expiry_date
FROM Food_Item
WHERE expiry_date BETWEEN CURDATE() AND (CURDATE() + INTERVAL 3 DAY);

-- Query 9: Today’s donations
SELECT item_id, name, qty, created_at
FROM Food_Item
WHERE DATE(created_at)=CURDATE();

-- Query 10: Pending or picked deliveries
SELECT delivery_id, item_id, ngo_id, donor_id, status
FROM Delivery
WHERE status IN ('pending','picked')
ORDER BY created_at DESC;

-- ============================================================
-- END OF FULL SCRIPT
-- ============================================================
