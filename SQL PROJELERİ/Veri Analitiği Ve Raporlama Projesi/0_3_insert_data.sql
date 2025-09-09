Örnek veri ekleme

-- Müşteriler
INSERT INTO musteriler (ad, soyad, sehir, kayit_tarihi)
VALUES
('Ahmet', 'Yılmaz', 'İstanbul', '2023-01-10'),
('Elif', 'Kara', 'Ankara', '2023-02-05'),
('Mehmet', 'Demir', 'İzmir', '2023-03-15');

-- Ürünler
INSERT INTO urunler (urun_adi, kategori, fiyat)
VALUES
('Laptop', 'Elektronik', 10000.00),
('Telefon', 'Elektronik', 7000.00),
('Kulaklık', 'Aksesuar', 500.00);

-- Satışlar
INSERT INTO satislar (musteri_id, urun_id, miktar, satis_tarihi)
VALUES
(1, 1, 1, '2025-09-01'),
(2, 2, 2, '2025-09-02'),
(3, 3, 3, '2025-09-03'),
(1, 3, 1, '2025-09-05');