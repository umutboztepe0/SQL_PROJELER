Hasta verileri
INSERT INTO hastalar (ad, soyad, dogum_tarihi, telefon, adres) VALUES
('Ahmet', 'Yılmaz', '1990-05-12', '05051234567', 'Ankara'),
('Ayşe', 'Demir', '1985-11-23', '05321234567', 'İstanbul'),
('Mehmet', 'Kara', '1993-02-14', '05431234567', 'İzmir');

-- Doktor verileri
INSERT INTO doktorlar (ad, soyad, uzmanlik, telefon) VALUES
('Ali', 'Öztürk', 'Kardiyoloji', '05012345678'),
('Zeynep', 'Koç', 'Nöroloji', '05022345678'),
('Murat', 'Çelik', 'Ortopedi', '05032345678');

-- Randevu verileri
INSERT INTO randevular (hasta_id, doktor_id, randevu_tarihi, durum) VALUES
(1, 1, '2025-09-15 10:00:00', 'Beklemede'),
(2, 2, '2025-09-16 14:30:00', 'Beklemede'),
(3, 3, '2025-09-17 09:00:00', 'Beklemede');

-- Reçete verileri
INSERT INTO receteler (randevu_id, ilac_adi, dozaj) VALUES
(1, 'Parol', '2x1'),
(2, 'Aspirin', '1x1'),
(3, 'Augmentin', '3x1');