-- Örnek veri ekleme

-- Masalar
INSERT INTO masalar (masa_numarasi, kapasite)
VALUES
(1, 4),
(2, 2),
(3, 6);

-- Müşteriler
INSERT INTO musteriler (ad, soyad, telefon)
VALUES
('Ahmet', 'Yılmaz', '05551234567'),
('Elif', 'Kara', '05559876543');

-- Ürünler
INSERT INTO urunler (urun_adi, fiyat)
VALUES
('Pizza Margherita', 75.00),
('Burger', 50.00),
('Coca-Cola', 15.00),
('Salata', 25.00);

-- Siparişler
INSERT INTO siparisler (musteri_id, masa_id, siparis_tarihi, toplam)
VALUES
(1, 1, '2025-09-10 19:30:00', 140.00),
(2, 2, '2025-09-10 20:00:00', 90.00);

-- Sipariş Detayları
INSERT INTO siparis_detay (siparis_id, urun_id, miktar)
VALUES
(1, 1, 1),
(1, 4, 1),
(2, 2, 1),
(2, 3, 1);