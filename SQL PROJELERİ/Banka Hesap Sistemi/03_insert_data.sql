Kullanıcı verileri
INSERT INTO kullanicilar (ad, soyad, email, sifre, adres) VALUES
('Ahmet', 'Yılmaz', 'ahmet@example.com', '123456', 'Ankara'),
('Ayşe', 'Demir', 'ayse@example.com', '123456', 'İstanbul'),
('Mehmet', 'Kara', 'mehmet@example.com', '123456', 'İzmir');

-- Ürün verileri
INSERT INTO urunler (urun_adi, fiyat, stok, kategori) VALUES
('Kulaklık', 150.00, 50, 'Elektronik'),
('Telefon', 5000.00, 20, 'Elektronik'),
('Laptop', 15000.00, 10, 'Bilgisayar'),
('Klavye', 250.00, 30, 'Bilgisayar');

-- Siparişler
INSERT INTO siparisler (kullanici_id, toplam_tutar) VALUES
(1, 5150.00),
(2, 15250.00);

-- Sipariş detayları
INSERT INTO siparis_detay (siparis_id, urun_id, adet, toplam_fiyat) VALUES
(1, 1, 1, 150.00),
(1, 2, 1, 5000.00),
(2, 3, 1, 15000.00),
(2, 4, 1, 250.00);