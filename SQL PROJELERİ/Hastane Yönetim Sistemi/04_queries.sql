Tüm hastaları listeleme
SELECT * FROM hastalar;

-- Tüm doktorları listeleme
SELECT * FROM doktorlar;

-- Belirli bir hastanın randevularını listeleme
SELECT h.ad, h.soyad, d.ad AS doktor_adi, d.soyad AS doktor_soyadi, r.randevu_tarihi, r.durum
FROM randevular r
JOIN hastalar h ON r.hasta_id = h.hasta_id
JOIN doktorlar d ON r.doktor_id = d.doktor_id
WHERE h.hasta_id = 1;

-- Doktor başına randevu sayısı
SELECT d.ad, d.soyad, COUNT(r.randevu_id) AS toplam_randevu
FROM doktorlar d
LEFT JOIN randevular r ON d.doktor_id = r.doktor_id
GROUP BY d.doktor_id;

-- Reçeteleri ve hastalarını listeleme
SELECT h.ad AS hasta_adi, h.soyad AS hasta_soyadi, rec.ilac_adi, rec.dozaj
FROM receteler rec
JOIN randevular r ON rec.randevu_id = r.randevu_id
JOIN hastalar h ON r.hasta_id = h.hasta_id;

-- Bekleyen randevuları listeleme
SELECT r.randevu_id, h.ad, h.soyad, r.randevu_tarihi
FROM randevular r
JOIN hastalar h ON r.hasta_id = h.hasta_id
WHERE r.durum = 'Beklemede'
ORDER BY r.randevu_tarihi ASC;