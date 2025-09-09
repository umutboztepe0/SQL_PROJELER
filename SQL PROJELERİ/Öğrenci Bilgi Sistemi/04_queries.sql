Tüm öğrencileri listeleme
SELECT * FROM ogrenciler;

-- Bir öğrencinin aldığı dersleri listeleme
SELECT o.ad, o.soyad, d.ders_adi, n.vize, n.final, n.ortalama
FROM notlar n
JOIN ogrenciler o ON n.ogrenci_id = o.ogrenci_id
JOIN dersler d ON n.ders_id = d.ders_id
WHERE o.ogrenci_id = 1;

-- Ortalama 60 üzeri olan öğrencileri listeleme
SELECT o.ad, o.soyad, d.ders_adi, n.ortalama
FROM notlar n
JOIN ogrenciler o ON n.ogrenci_id = o.ogrenci_id
JOIN dersler d ON n.ders_id = d.ders_id
WHERE n.ortalama >= 60;

-- Öğrenci genel ortalamalarını hesaplama
SELECT o.ad, o.soyad, ROUND(AVG(n.ortalama), 2) AS genel_ortalama
FROM notlar n
JOIN ogrenciler o ON n.ogrenci_id = o.ogrenci_id
GROUP BY o.ogrenci_id;