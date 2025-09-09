-- Örnek veri ekleme

-- Kullanıcılar
INSERT INTO kullanicilar (ad, soyad, email, sifre)
VALUES
('Ahmet', 'Yılmaz', 'ahmet@example.com', 'sifre123'),
('Elif', 'Kara', 'elif@example.com', 'sifre456'),
('Mehmet', 'Demir', 'mehmet@example.com', 'sifre789');

-- Paylaşımlar
INSERT INTO paylasimlar (kullanici_id, icerik)
VALUES
(1, 'Bugün harika bir gün!'),
(2, 'Yeni projemi tamamladım.'),
(3, 'SQL çalışmaları çok eğlenceli!');

-- Yorumlar
INSERT INTO yorumlar (paylasim_id, kullanici_id, icerik)
VALUES
(1, 2, 'Harika!'),
(1, 3, 'Bence de!'),
(2, 1, 'Tebrikler!');

-- Takipler
INSERT INTO takipler (takip_eden_id, takip_edilen_id)
VALUES
(1, 2),
(2, 1),
(3, 1);