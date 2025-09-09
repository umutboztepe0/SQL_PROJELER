Tabloların oluşturulması

-- Masalar Tablosu
CREATE TABLE masalar (
    masa_id INT AUTO_INCREMENT PRIMARY KEY,
    masa_numarasi INT NOT NULL,
    kapasite INT NOT NULL
);

-- Müşteriler Tablosu
CREATE TABLE musteriler (
    musteri_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    telefon VARCHAR(20)
);

-- Ürünler Tablosu
CREATE TABLE urunler (
    urun_id INT AUTO_INCREMENT PRIMARY KEY,
    urun_adi VARCHAR(100) NOT NULL,
    fiyat DECIMAL(10,2) NOT NULL
);

-- Siparişler Tablosu
CREATE TABLE siparisler (
    siparis_id INT AUTO_INCREMENT PRIMARY KEY,
    musteri_id INT,
    masa_id INT,
    siparis_tarihi DATETIME,
    toplam DECIMAL(10,2),
    FOREIGN KEY (musteri_id) REFERENCES musteriler(musteri_id),
    FOREIGN KEY (masa_id) REFERENCES masalar(masa_id)
);

-- Sipariş Detayları Tablosu
CREATE TABLE siparis_detay (
    detay_id INT AUTO_INCREMENT PRIMARY KEY,
    siparis_id INT,
    urun_id INT,
    miktar INT,
    FOREIGN KEY (siparis_id) REFERENCES siparisler(siparis_id),
    FOREIGN KEY (urun_id) REFERENCES urunler(urun_id)
);