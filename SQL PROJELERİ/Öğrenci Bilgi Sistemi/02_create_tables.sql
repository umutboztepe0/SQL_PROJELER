Öğrenciler tablosu
CREATE TABLE ogrenciler (
    ogrenci_id INT PRIMARY KEY AUTO_INCREMENT,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    dogum_tarihi DATE,
    bolum VARCHAR(100)
);

-- Dersler tablosu
CREATE TABLE dersler (
    ders_id INT PRIMARY KEY AUTO_INCREMENT,
    ders_adi VARCHAR(100) NOT NULL,
    kredi INT NOT NULL
);

-- Notlar tablosu
CREATE TABLE notlar (
    not_id INT PRIMARY KEY AUTO_INCREMENT,
    ogrenci_id INT,
    ders_id INT,
    vize INT,
    final INT,
    ortalama FLOAT,
    FOREIGN KEY (ogrenci_id) REFERENCES ogrenciler(ogrenci_id),
    FOREIGN KEY (ders_id) REFERENCES dersler(ders_id)
);