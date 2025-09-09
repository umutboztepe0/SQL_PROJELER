Örnek sorgular

-- Ürün bazlı toplam satış ve gelir
SELECT u.urun_adi, SUM(s.miktar) AS toplam_satis, SUM(s.miktar * u.fiyat) AS toplam_gelir
FROM satislar s
JOIN urunler u ON s.urun_id = u.urun_id
GROUP BY u.urun_adi;

-- Müşteri bazlı toplam harcama
SELECT m.ad, m.soyad, SUM(s.miktar * u.fiyat) AS toplam_harcama
FROM musteriler m
JOIN satislar s ON m.musteri_id = s.musteri_id
JOIN urunler u ON s.urun_id = u.urun_id
GROUP BY m.musteri_id;

-- Kategori bazlı toplam satış
SELECT u.kategori, SUM(s.miktar) AS toplam_satis, SUM(s.miktar * u.fiyat) AS toplam_gelir
FROM satislar s
JOIN urunler u ON s.urun_id = u.urun_id
GROUP BY u.kategori;

-- Analitik raporlar için veri toplama (örnek)
INSERT INTO analitik_raporlar (urun_id, toplam_satis, toplam_gelir, rapor_tarihi)
SELECT u.urun_id, SUM(s.miktar), SUM(s.miktar * u.fiyat), CURRENT_DATE
FROM urunler u
LEFT JOIN satislar s ON u.urun_id = s.urun_id
GROUP BY u.urun_id;