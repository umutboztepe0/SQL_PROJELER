 Tabloların oluşturulması

-- Çalışanlar Tablosu
CREATE TABLE calisanlar (
    calisan_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    dogum_tarihi DATE,
    pozisyon_id INT,
    maas DECIMAL(10,2),
    baslama_tarihi DATE
);

-- Pozisyonlar Tablosu
CREATE TABLE pozisyonlar (
    pozisyon_id INT AUTO_INCREMENT PRIMARY KEY,
    pozisyon_adi VARCHAR(50) NOT NULL,
    departman VARCHAR(50)
);

-- İzinler Tablosu
CREATE TABLE izinler (
    izin_id INT AUTO_INCREMENT PRIMARY KEY,
    calisan_id INT,
    izin_turu VARCHAR(50),
    baslangic_tarihi DATE,
    bitis_tarihi DATE,
    FOREIGN KEY (calisan_id) REFERENCES calisanlar(calisan_id)
);

-- Performans Tablosu
CREATE TABLE performans (
    performans_id INT AUTO_INCREMENT PRIMARY KEY,
    calisan_id INT,
    yil INT,
    puan INT,
    yorum TEXT,
    FOREIGN KEY (calisan_id) REFERENCES calisanlar(calisan_id)
);