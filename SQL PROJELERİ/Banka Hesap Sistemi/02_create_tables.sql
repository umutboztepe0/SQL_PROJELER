Kullanıcılar tablosu
CREATE TABLE kullanicilar (
    kullanici_id INT PRIMARY KEY AUTO_INCREMENT,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    sifre VARCHAR(100) NOT NULL,
    adres TEXT
);

-- Ürünler tablosu
CREATE TABLE urunler (
    urun_id INT PRIMARY KEY AUTO_INCREMENT,
    urun_adi VARCHAR(100) NOT NULL,
    fiyat DECIMAL(10,2) NOT NULL,
    stok INT NOT NULL,
    kategori VARCHAR(50)
);

-- Siparişler tablosu
CREATE TABLE siparisler (
    siparis_id INT PRIMARY KEY AUTO_INCREMENT,
    kullanici_id INT,
    siparis_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    toplam_tutar DECIMAL(10,2),
    FOREIGN KEY (kullanici_id) REFERENCES kullanicilar(kullanici_id)
);

-- Sipariş Detayları tablosu
CREATE TABLE siparis_detay (
    detay_id INT PRIMARY KEY AUTO_INCREMENT,
    siparis_id INT,
    urun_id INT,
    adet INT,
    toplam_fiyat DECIMAL(10,2),
    FOREIGN KEY (siparis_id) REFERENCES siparisler(siparis_id),
    FOREIGN KEY (urun_id) REFERENCES urunler(urun_id)
);