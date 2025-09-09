Örnek veri ekleme

-- Pozisyonlar
INSERT INTO pozisyonlar (pozisyon_adi, departman)
VALUES
('Yazılım Mühendisi', 'IT'),
('İnsan Kaynakları Uzmanı', 'HR'),
('Finans Analisti', 'Finans');

-- Çalışanlar
INSERT INTO calisanlar (ad, soyad, dogum_tarihi, pozisyon_id, maas, baslama_tarihi)
VALUES
('Ahmet', 'Yılmaz', '1995-03-10', 1, 15000, '2023-01-10'),
('Elif', 'Kara', '1990-07-25', 2, 12000, '2022-05-01'),
('Mehmet', 'Demir', '1988-12-12', 3, 13000, '2021-09-15');

-- İzinler
INSERT INTO izinler (calisan_id, izin_turu, baslangic_tarihi, bitis_tarihi)
VALUES
(1, 'Yıllık İzin', '2025-07-01', '2025-07-10'),
(2, 'Hastalık İzni', '2025-08-05', '2025-08-07');

-- Performans
INSERT INTO performans (calisan_id, yil, puan, yorum)
VALUES
(1, 2024, 90, 'Mükemmel performans'),
(2, 2024, 85, 'İyi performans'),
(3, 2024, 88, 'Başarılı');