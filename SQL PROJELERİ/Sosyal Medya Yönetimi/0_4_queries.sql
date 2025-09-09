 Örnek sorgular

-- Tüm kullanıcılar ve kayıt tarihleri
SELECT * FROM kullanicilar;

-- Belirli kullanıcının paylaşımları ve yorumları
SELECT p.paylasim_id, p.icerik, y.icerik AS yorum
FROM paylasimlar p
LEFT JOIN yorumlar y ON p.paylasim_id = y.paylasim_id
WHERE p.kullanici_id = 1;

-- Takipçi ve takip edilen sayısı
SELECT k.ad, k.soyad,
       (SELECT COUNT(*) FROM takipler t WHERE t.takip_edilen_id = k.kullanici_id) AS takipci_sayisi,
       (SELECT COUNT(*) FROM takipler t WHERE t.takip_eden_id = k.kullanici_id) AS takip_edilen_sayisi
FROM kullanicilar k;

-- Kullanıcı ve paylaşımları
SELECT k.ad, k.soyad, COUNT(p.paylasim_id) AS paylasim_sayisi
FROM kullanicilar k
LEFT JOIN paylasimlar p ON k.kullanici_id = p.kullanici_id
GROUP BY k.kullanici_id;