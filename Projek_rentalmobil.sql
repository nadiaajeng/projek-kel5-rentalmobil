CREATE DATABASE projek_rentalmobil;

CREATE TABLE user (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(100) NOT NULL,
  nama_lengkap VARCHAR(100),
  role ENUM('root','staff') NOT NULL
);

CREATE TABLE customer (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  alamat TEXT,
  no_hp VARCHAR(15),
  email VARCHAR(100)
);

CREATE TABLE mobil (
  id INT AUTO_INCREMENT PRIMARY KEY,
  merk VARCHAR(50),
  model VARCHAR(50),
  tahun YEAR,
  harga_sewa DECIMAL(10,2),
  status ENUM('tersedia','disewa') DEFAULT 'tersedia'
);

CREATE TABLE transaksi (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_customer INT,
  id_mobil INT,
  id_user INT,
  tanggal_sewa DATE,
  tanggal_kembali DATE,
  total DECIMAL(10,2),
  FOREIGN KEY (id_customer) REFERENCES customer(id),
  FOREIGN KEY (id_mobil) REFERENCES mobil(id),
  FOREIGN KEY (id_user) REFERENCES user(id)
);

CREATE TABLE pembayaran (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_transaksi INT UNIQUE,
  tanggal_bayar DATE,
  jumlah DECIMAL(10,2),
  metode ENUM('cash','transfer','ewallet'),
  FOREIGN KEY (id_transaksi) REFERENCES transaksi(id)
);

INSERT INTO user (username, password, nama_lengkap, role) VALUES
('root', 'root123', 'Administrator Sistem', 'root'),
('staff1', 'staff123', 'Budi Santoso', 'staff'),
('staff2', 'staff123', 'Citra Dewi', 'staff'),
('staff3', 'staff123', 'Doni Pratama', 'staff'),
('staff4', 'staff123', 'Eka Lestari', 'staff'),
('staff5', 'staff123', 'Fajar Nugroho', 'staff'),
('staff6', 'staff123', 'Gina Maharani', 'staff'),
('staff7', 'staff123', 'Hari Setiawan', 'staff'),
('staff8', 'staff123', 'Indah Puspita', 'staff'),
('staff9', 'staff123', 'Joko Susilo', 'staff'),
('staff10', 'staff123', 'Kiki Ramadhan', 'staff'),
('staff11', 'staff123', 'Lina Kartika', 'staff'),
('staff12', 'staff123', 'Maman Firmansyah', 'staff'),
('staff13', 'staff123', 'Nina Sari', 'staff'),
('staff14', 'staff123', 'Oki Prasetyo', 'staff'),
('staff15', 'staff123', 'Putri Ayu', 'staff'),
('staff16', 'staff123', 'Rudi Hartono', 'staff'),
('staff17', 'staff123', 'Sinta Dewi', 'staff'),
('staff18', 'staff123', 'Tono Wijaya', 'staff'),
('staff19', 'staff123', 'Umi Rahma', 'staff');

INSERT INTO customer (nama, alamat, no_hp, email) VALUES
('Andi', 'Jakarta', '081234567890', 'andi@mail.com'),
('Budi', 'Depok', '081234567891', 'budi@mail.com'),
('Citra', 'Bogor', '081234567892', 'citra@mail.com'),
('Doni', 'Bekasi', '081234567893', 'doni@mail.com'),
('Eka', 'Tangerang', '081234567894', 'eka@mail.com'),
('Fajar', 'Bandung', '081234567895', 'fajar@mail.com'),
('Gina', 'Surabaya', '081234567896', 'gina@mail.com'),
('Hari', 'Semarang', '081234567897', 'hari@mail.com'),
('Indah', 'Yogyakarta', '081234567898', 'indah@mail.com'),
('Joko', 'Solo', '081234567899', 'joko@mail.com'),
('Kiki', 'Malang', '081234567800', 'kiki@mail.com'),
('Lina', 'Medan', '081234567801', 'lina@mail.com'),
('Maman', 'Palembang', '081234567802', 'maman@mail.com'),
('Nina', 'Padang', '081234567803', 'nina@mail.com'),
('Oki', 'Pontianak', '081234567804', 'oki@mail.com'),
('Putri', 'Bali', '081234567805', 'putri@mail.com'),
('Rudi', 'Makassar', '081234567806', 'rudi@mail.com'),
('Sinta', 'Manado', '081234567807', 'sinta@mail.com'),
('Tono', 'Balikpapan', '081234567808', 'tono@mail.com'),
('Umi', 'Batam', '081234567809', 'umi@mail.com');

INSERT INTO mobil (merk, model, tahun, harga_sewa, status) VALUES
('Toyota', 'Avanza', 2020, 350000, 'tersedia'),
('Honda', 'Brio', 2021, 300000, 'tersedia'),
('Suzuki', 'Ertiga', 2019, 320000, 'tersedia'),
('Mitsubishi', 'Xpander', 2022, 400000, 'tersedia'),
('Daihatsu', 'Xenia', 2020, 330000, 'tersedia'),
('Toyota', 'Innova', 2021, 450000, 'tersedia'),
('Honda', 'Jazz', 2018, 370000, 'tersedia'),
('Suzuki', 'Swift', 2019, 360000, 'tersedia'),
('Nissan', 'Livina', 2020, 340000, 'tersedia'),
('Mazda', 'CX-5', 2022, 600000, 'tersedia'),
('Toyota', 'Fortuner', 2021, 700000, 'tersedia'),
('Honda', 'CR-V', 2022, 650000, 'tersedia'),
('Mitsubishi', 'Pajero', 2021, 750000, 'tersedia'),
('Daihatsu', 'Terios', 2020, 380000, 'tersedia'),
('Suzuki', 'XL7', 2021, 390000, 'tersedia'),
('Toyota', 'Yaris', 2019, 350000, 'tersedia'),
('Honda', 'City', 2020, 360000, 'tersedia'),
('Mazda', '2', 2021, 370000, 'tersedia'),
('Nissan', 'Juke', 2018, 400000, 'tersedia'),
('Toyota', 'Camry', 2022, 800000, 'tersedia');

INSERT INTO transaksi (id_customer, id_mobil, id_user, tanggal_sewa, tanggal_kembali, total) VALUES
(1, 1, 2, '2026-06-01', '2026-06-03', 700000),
(2, 2, 3, '2026-06-02', '2026-06-04', 600000),
(3, 3, 4, '2026-06-03', '2026-06-05', 640000),
(4, 4, 5, '2026-06-04', '2026-06-06', 800000),
(5, 5, 6, '2026-06-05', '2026-06-07', 660000),
(6, 6, 7, '2026-06-06', '2026-06-08', 900000),
(7, 7, 8, '2026-06-07', '2026-06-09', 740000),
(8, 8, 9, '2026-06-08', '2026-06-10', 720000),
(9, 9, 10, '2026-06-09', '2026-06-11', 680000),
(10, 10, 11, '2026-06-10', '2026-06-12', 1200000),
(11, 11, 12, '2026-06-11', '2026-06-13', 1400000),
(12, 12, 13, '2026-06-12', '2026-06-14', 1300000),
(13, 13, 14, '2026-06-13', '2026-06-15', 1500000),
(14, 14, 15, '2026-06-14', '2026-06-16', 760000),
(15, 15, 16, '2026-06-15', '2026-06-17', 780000),
(16, 16, 17, '2026-06-16', '2026-06-18', 700000),
(17, 17, 18, '2026-06-17', '2026-06-19', 720000),
(18, 18, 19, '2026-06-18', '2026-06-20', 740000),
(19, 19, 3, '2026-06-19', '2026-06-21', 800000),
(20, 20, 4, '2026-06-20', '2026-06-22', 1600000);

INSERT INTO pembayaran (id_transaksi, tanggal_bayar, jumlah, metode) VALUES
(1, '2026-06-01', 700000, 'cash'),
(2, '2026-06-02', 600000, 'transfer'),
(3, '2026-06-03', 640000, 'ewallet'),
(4, '2026-06-04', 800000, 'cash'),
(5, '2026-06-05', 660000, 'transfer'),
(6, '2026-06-06', 900000, 'ewallet'),
(7, '2026-06-07', 740000, 'cash'),
(8, '2026-06-08', 720000, 'transfer'),
(9, '2026-06-09', 680000, 'ewallet'),
(10, '2026-06-10', 1200000, 'cash'),
(11, '2026-06-11', 1400000, 'transfer'),
(12, '2026-06-12', 1300000, 'ewallet'),
(13, '2026-06-13', 1500000, 'cash'),
(14, '2026-06-14', 760000, 'transfer'),
(15, '2026-06-15', 780000, 'ewallet'),
(16, '2026-06-16', 700000, 'cash'),
(17, '2026-06-17', 720000, 'transfer'),
(18, '2026-06-18', 740000, 'ewallet'),
(19, '2026-06-19', 800000, 'cash'),
(20, '2026-06-20', 1600000, 'transfer');

DELIMITER //
CREATE PROCEDURE tambah_customer(
  IN p_nama VARCHAR(100), 
  IN p_alamat TEXT, 
  IN p_no_hp VARCHAR(15), 
  IN p_email VARCHAR(100)
)
BEGIN
  INSERT INTO customer(nama, alamat, no_hp, email) 
  VALUES(p_nama, p_alamat, p_no_hp, p_email);
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE update_status_mobil(IN p_id INT, IN p_status ENUM('tersedia','disewa'))
BEGIN
  UPDATE mobil SET status = p_status WHERE id = p_id;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE hitung_total(IN p_id_transaksi INT)
BEGIN
  UPDATE transaksi 
  SET total = (SELECT harga_sewa FROM mobil WHERE id = transaksi.id_mobil)
  WHERE id = p_id_transaksi;
END //
DELIMITER ;

CREATE TRIGGER mobil_disewa AFTER INSERT ON transaksi
FOR EACH ROW
UPDATE mobil SET status='disewa' WHERE id=NEW.id_mobil;

CREATE TRIGGER mobil_tersedia AFTER DELETE ON transaksi
FOR EACH ROW
UPDATE mobil SET status='tersedia' WHERE id=OLD.id_mobil;

DELIMITER //
CREATE TRIGGER cek_pembayaran 
BEFORE INSERT ON pembayaran
FOR EACH ROW
BEGIN
    IF NEW.jumlah <= 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Jumlah_pembayaran_tidak_valid';
    END IF;
END //
DELIMITER ;

CREATE INDEX idx_customer_nama ON customer(nama);
CREATE INDEX idx_mobil_merk ON mobil(merk);
CREATE INDEX idx_transaksi_tanggal ON transaksi(tanggal_sewa);

CREATE VIEW v_transaksi AS
SELECT t.id, c.nama AS customer, m.merk, m.model, t.tanggal_sewa, t.tanggal_kembali, t.total
FROM transaksi t
JOIN customer c ON t.id_customer = c.id
JOIN mobil m ON t.id_mobil = m.id
ORDER BY t.tanggal_sewa DESC;

CREATE VIEW v_total_customer AS
SELECT c.nama, SUM(t.total) AS total_sewa
FROM transaksi t
JOIN customer c ON t.id_customer = c.id
GROUP BY c.nama
ORDER BY total_sewa DESC;

CREATE VIEW v_mobil_disewa AS
SELECT m.merk, m.model, t.tanggal_sewa, t.tanggal_kembali
FROM mobil m
JOIN transaksi t ON m.id = t.id_mobil
WHERE m.status='disewa'
ORDER BY t.tanggal_sewa;

-- Root user
CREATE USER 'root'@'localhost' IDENTIFIED BY 'rootpassword';
GRANT ALL PRIVILEGES ON projek_rentalmobil.* TO 'root'@'localhost' WITH GRANT OPTION;

-- Staff user
CREATE USER 'staff'@'localhost' IDENTIFIED BY 'staffpassword';
GRANT SELECT, INSERT, UPDATE ON projek_rentalmobil.* TO 'staff'@'localhost';

SELECT * FROM v_total_customer;
SELECT * FROM v_transaksi;

UPDATE mobil SET status='disewa' WHERE id=1;
SELECT * FROM v_mobil_disewa;
