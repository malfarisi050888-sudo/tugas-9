-- Database: kasir_parfum
CREATE DATABASE IF NOT EXISTS kasir_parfum;
USE kasir_parfum;

-- Tabel 1: users (untuk login admin)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nama_lengkap VARCHAR(100) NOT NULL,
    role ENUM('admin', 'kasir') DEFAULT 'kasir',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel 2: products (produk parfum)
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode_produk VARCHAR(50) NOT NULL UNIQUE,
    nama_produk VARCHAR(100) NOT NULL,
    kategori VARCHAR(50) NOT NULL,
    harga DECIMAL(10,2) NOT NULL,
    stok INT NOT NULL DEFAULT 0,
    deskripsi TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabel 3: transactions (transaksi penjualan)
CREATE TABLE IF NOT EXISTS transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode_transaksi VARCHAR(50) NOT NULL UNIQUE,
    tanggal DATETIME NOT NULL,
    total_harga DECIMAL(10,2) NOT NULL,
    bayar DECIMAL(10,2) NOT NULL,
    kembalian DECIMAL(10,2) NOT NULL,
    nama_pelanggan VARCHAR(100),
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Tabel 4: transaction_details (detail transaksi)
CREATE TABLE IF NOT EXISTS transaction_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id INT NOT NULL,
    product_id INT NOT NULL,
    nama_produk VARCHAR(100) NOT NULL,
    harga DECIMAL(10,2) NOT NULL,
    jumlah INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (transaction_id) REFERENCES transactions(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- Insert default admin user (username: admin, password: faris)
INSERT INTO users (username, password, nama_lengkap, role) VALUES 
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator', 'admin');
-- Password 'faris' sudah di-hash dengan password_hash()

-- Insert sample products
INSERT INTO products (kode_produk, nama_produk, kategori, harga, stok, deskripsi) VALUES
('PRF001', 'Chanel No. 5', 'Luxury', 2500000, 15, 'Parfum mewah dengan aroma floral klasik'),
('PRF002', 'Dior Sauvage', 'Premium', 1800000, 20, 'Parfum pria dengan aroma segar dan maskulin'),
('PRF003', 'Versace Eros', 'Premium', 1500000, 25, 'Parfum pria dengan aroma mint dan vanilla'),
('PRF004', 'Lancome La Vie Est Belle', 'Luxury', 2200000, 10, 'Parfum wanita dengan aroma manis dan elegan'),
('PRF005', 'Hugo Boss Bottled', 'Regular', 950000, 30, 'Parfum pria untuk sehari-hari'),
('PRF006', 'Calvin Klein Eternity', 'Regular', 850000, 35, 'Parfum unisex dengan aroma fresh');

-- Insert sample transaction
INSERT INTO transactions (kode_transaksi, tanggal, total_harga, bayar, kembalian, nama_pelanggan, user_id) VALUES
('TRX001', NOW(), 4300000, 4500000, 200000, 'Budi Santoso', 1);

INSERT INTO transaction_details (transaction_id, product_id, nama_produk, harga, jumlah, subtotal) VALUES
(1, 1, 'Chanel No. 5', 2500000, 1, 2500000),
(1, 2, 'Dior Sauvage', 1800000, 1, 1800000);
