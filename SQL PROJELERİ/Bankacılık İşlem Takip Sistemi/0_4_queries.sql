Örnek sorgular

-- Tüm müşteriler ve hesap bilgileri
SELECT m.ad, m.soyad, h.hesap_id, h.hesap_turu, h.bakiye
FROM musteriler m
JOIN hesaplar h ON m.musteri_id = h.musteri_id;

-- Hesap bazlı işlemler
SELECT h.hesap_id, i.islem_turu, i.miktar, i.islem_tarihi
FROM islemler i
JOIN hesaplar h ON i.hesap_id = h.hesap_id
WHERE h.hesap_id = 1;

-- Müşteri bazlı toplam bakiye
SELECT m.ad, m.soyad, SUM(h.bakiye) AS toplam_bakiye
FROM musteriler m
JOIN hesaplar h ON m.musteri_id = h.musteri_id
GROUP BY m.musteri_id;

-- Kredi kartı limit ve müşteri bilgisi
SELECT k.kart_numarasi, k.limit_tutari, m.ad, m.soyad
FROM kartlar k
JOIN musteriler m ON k.musteri_id = m.musteri_id;