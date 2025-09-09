Tabloların oluşturulması

-- Müşteriler Tablosu
CREATE TABLE musteriler (
    musteri_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50),
    soyad VARCHAR(50),
    sehir VARCHAR(50),
    kayit_tarihi DATE
);

-- Ürünler Tablosu
CREATE TABLE urunler (
    urun_id INT AUTO_INCREMENT PRIMARY KEY,
    urun_adi VARCHAR(100),
    kategori VARCHAR(50),
    fiyat DECIMAL(10,2)
);

-- Satışlar Tablosu
CREATE TABLE satislar (
    satis_id INT AUTO_INCREMENT PRIMARY KEY,
    musteri_id INT,
    urun_id INT,
    miktar INT,
    satis_tarihi DATE,
    FOREIGN KEY (musteri_id) REFERENCES musteriler(musteri_id),
    FOREIGN KEY (urun_id) REFERENCES urunler(urun_id)
);

-- Analitik Raporlar Tablosu
CREATE TABLE analitik_raporlar (
    rapor_id INT AUTO_INCREMENT PRIMARY KEY,
    urun_id INT,
    toplam_satis INT,
    toplam_gelir DECIMAL(15,2),
    rapor_tarihi DATE,
    FOREIGN KEY (urun_id) REFERENCES urunler(urun_id)
);