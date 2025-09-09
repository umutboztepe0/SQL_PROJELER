-- Örnek veri ekleme

-- Müşteriler
INSERT INTO musteriler (ad, soyad, email, telefon)
VALUES
('Ahmet', 'Yılmaz', 'ahmet@example.com', '05551234567'),
('Elif', 'Kara', 'elif@example.com', '05559876543');

-- Hesaplar
INSERT INTO hesaplar (musteri_id, bakiye, hesap_turu, acilis_tarihi)
VALUES
(1, 5000.00, 'Vadesiz', '2023-01-10'),
(2, 10000.00, 'Vadesiz', '2022-05-01');

-- Kredi Kartları
INSERT INTO kartlar (musteri_id, kart_numarasi, limit_tutari, bitis_tarihi)
VALUES
(1, '1234-5678-9012-3456', 20000.00, '2026-12-31'),
(2, '9876-5432-1098-7654', 15000.00, '2025-11-30');

-- İşlemler
INSERT INTO islemler (hesap_id, islem_turu, miktar)
VALUES
(1, 'Para Yatırma', 2000.00),
(1, 'Para Çekme', 500.00),
(2, 'Para Yatırma', 3000.00),
(2, 'Para Çekme', 1000.00);