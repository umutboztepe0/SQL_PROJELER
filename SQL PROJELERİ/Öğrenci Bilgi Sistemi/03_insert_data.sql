Öğrenci verileri
INSERT INTO ogrenciler (ad, soyad, dogum_tarihi, bolum) VALUES
('Ahmet', 'Yılmaz', '2000-05-14', 'Bilgisayar Mühendisliği'),
('Ayşe', 'Demir', '1999-11-02', 'Yazılım Mühendisliği'),
('Mehmet', 'Kara', '2001-03-21', 'Elektrik Elektronik');

-- Ders verileri
INSERT INTO dersler (ders_adi, kredi) VALUES
('Veri Tabanı Yönetimi', 4),
('Algoritmalar', 3),
('Yapay Zeka', 4);

-- Not verileri
INSERT INTO notlar (ogrenci_id, ders_id, vize, final, ortalama) VALUES
(1, 1, 80, 90, (80*0.4 + 90*0.6)),
(1, 2, 70, 85, (70*0.4 + 85*0.6)),
(2, 3, 65, 75, (65*0.4 + 75*0.6));