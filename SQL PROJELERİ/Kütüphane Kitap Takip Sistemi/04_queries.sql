Tüm üyeleri listeleme
SELECT * FROM uyeler;

-- Tüm kitapları listeleme
SELECT * FROM kitaplar;

-- Mevcut stokta bulunan kitapları listeleme
SELECT kitap_adi, yazar, stok FROM kitaplar WHERE stok > 0;

-- Belirli bir üyenin ödünç aldığı kitapları listeleme
SELECT u.ad, u.soyad, k.kitap_adi, o.alis_tarihi, o.teslim_tarihi, o.durum
FROM odunc o
JOIN uyeler u ON o.uye_id = u.uye_id
JOIN kitaplar k ON o.kitap_id = k.kitap_id
WHERE u.uye_id = 1;

-- Teslim edilmemiş kitapları listeleme
SELECT u.ad, u.soyad, k.kitap_adi, o.alis_tarihi, o.teslim_tarihi
FROM odunc o
JOIN uyeler u ON o.uye_id = u.uye_id
JOIN kitaplar k ON o.kitap_id = k.kitap_id
WHERE o.durum = 'Teslim Edilmedi';

-- En çok ödünç alınan kitapları listeleme
SELECT k.kitap_adi, COUNT(o.odunc_id) AS toplam_odunc
FROM odunc o
JOIN kitaplar k ON o.kitap_id = k.kitap_id
GROUP BY k.kitap_adi
ORDER BY toplam_odunc DESC;