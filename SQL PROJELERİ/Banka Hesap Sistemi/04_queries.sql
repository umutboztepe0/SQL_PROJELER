Tüm ürünleri listeleme
SELECT * FROM urunler;

-- Stoktaki ürünleri kontrol etme
SELECT urun_adi, stok FROM urunler WHERE stok > 0;

-- Belirli bir kullanıcının siparişlerini görüntüleme
SELECT s.siparis_id, s.siparis_tarihi, s.toplam_tutar
FROM siparisler s
JOIN kullanicilar k ON s.kullanici_id = k.kullanici_id
WHERE k.kullanici_id = 1;

-- Sipariş detaylarını listeleme
SELECT s.siparis_id, k.ad, k.soyad, u.urun_adi, d.adet, d.toplam_fiyat
FROM siparis_detay d
JOIN siparisler s ON d.siparis_id = s.siparis_id
JOIN kullanicilar k ON s.kullanici_id = k.kullanici_id
JOIN urunler u ON d.urun_id = u.urun_id;

-- En çok satan ürünleri listeleme
SELECT u.urun_adi, SUM(d.adet) AS toplam_satis
FROM siparis_detay d
JOIN urunler u ON d.urun_id = u.urun_id
GROUP BY u.urun_adi
ORDER BY toplam_satis DESC;

-- Kullanıcı bazında toplam harcama raporu
SELECT k.ad, k.soyad, SUM(s.toplam_tutar) AS toplam_harcama
FROM siparisler s
JOIN kullanicilar k ON s.kullanici_id = k.kullanici_id
GROUP BY k.kullanici_id
ORDER BY toplam_harcama DESC;