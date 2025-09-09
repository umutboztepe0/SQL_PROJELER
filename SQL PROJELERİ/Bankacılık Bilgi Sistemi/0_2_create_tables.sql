-- Tabloların oluşturulması

-- Müşteriler Tablosu
CREATE TABLE musteriler (
    musteri_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    telefon VARCHAR(20)
);

-- Hesaplar Tablosu
CREATE TABLE hesaplar (
    hesap_id INT AUTO_INCREMENT PRIMARY KEY,
    musteri_id INT,
    bakiye DECIMAL(15,2) DEFAULT 0,
    hesap_turu VARCHAR(50),
    acilis_tarihi DATE,
    FOREIGN KEY (musteri_id) REFERENCES musteriler(musteri_id)
);

-- Kredi Kartları Tablosu
CREATE TABLE kartlar (
    kart_id INT AUTO_INCREMENT PRIMARY KEY,
    musteri_id INT,
    kart_numarasi VARCHAR(20),
    limit_tutari DECIMAL(15,2),
    bitis_tarihi DATE,
    FOREIGN KEY (musteri_id) REFERENCES musteriler(musteri_id)
);

-- İşlemler Tablosu
CREATE TABLE islemler (
    islem_id INT AUTO_INCREMENT PRIMARY KEY,
    hesap_id INT,
    islem_turu VARCHAR(50),
    miktar DECIMAL(15,2),
    islem_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (hesap_id) REFERENCES hesaplar(hesap_id)
);