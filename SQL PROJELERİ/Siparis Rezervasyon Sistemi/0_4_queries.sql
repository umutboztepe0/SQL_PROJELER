Örnek sorgular

-- Tüm masaları ve kapasitesini listele
SELECT * FROM masalar;

-- Tüm müşterilerin siparişleri
SELECT s.siparis_id, m.ad, m.soyad, s.siparis_tarihi, s.toplam
FROM siparisler s
JOIN musteriler m ON s.musteri_id = m.musteri_id;

-- Belirli bir siparişin detayları
SELECT sd.detay_id, u.urun_adi, sd.miktar, u.fiyat
FROM siparis_detay sd
JOIN urunler u ON sd.urun_id = u.urun_id
WHERE sd.siparis_id = 1;

-- Masa bazlı toplam sipariş geliri
SELECT s.masa_id, SUM(s.toplam) AS toplam_gelir
FROM siparisler s
GROUP BY s.masa_id;