-- Hastalar tablosu
CREATE TABLE hastalar (
    hasta_id INT PRIMARY KEY AUTO_INCREMENT,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    dogum_tarihi DATE,
    telefon VARCHAR(20),
    adres TEXT
);

-- Doktorlar tablosu
CREATE TABLE doktorlar (
    doktor_id INT PRIMARY KEY AUTO_INCREMENT,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    uzmanlik VARCHAR(100),
    telefon VARCHAR(20)
);

-- Randevular tablosu
CREATE TABLE randevular (
    randevu_id INT PRIMARY KEY AUTO_INCREMENT,
    hasta_id INT,
    doktor_id INT,
    randevu_tarihi DATETIME,
    durum ENUM('Beklemede', 'Tamamlandı', 'İptal Edildi') DEFAULT 'Beklemede',
    FOREIGN KEY (hasta_id) REFERENCES hastalar(hasta_id),
    FOREIGN KEY (doktor_id) REFERENCES doktorlar(doktor_id)
);

-- Reçeteler tablosu
CREATE TABLE receteler (
    recete_id INT PRIMARY KEY AUTO_INCREMENT,
    randevu_id INT,
    ilac_adi VARCHAR(100),
    dozaj VARCHAR(50),
    FOREIGN KEY (randevu_id) REFERENCES randevular(randevu_id)
);