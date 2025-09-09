CREATE TABLE uyeler (
    uye_id INT PRIMARY KEY AUTO_INCREMENT,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefon VARCHAR(20),
    adres TEXT
);

-- Kitaplar tablosu
CREATE TABLE kitaplar (
    kitap_id INT PRIMARY KEY AUTO_INCREMENT,
    kitap_adi VARCHAR(100) NOT NULL,
    yazar VARCHAR(100),
    yayin_yili INT,
    stok INT NOT NULL
);

-- Ödünç alınan kitaplar tablosu
CREATE TABLE odunc (
    odunc_id INT PRIMARY KEY AUTO_INCREMENT,
    uye_id INT,
    kitap_id INT,
    alis_tarihi DATE,
    teslim_tarihi DATE,
    durum ENUM('Teslim Edildi', 'Teslim Edilmedi') DEFAULT 'Teslim Edilmedi',
    FOREIGN KEY (uye_id) REFERENCES uyeler(uye_id),
    FOREIGN KEY (kitap_id) REFERENCES kitaplar(kitap_id)
);