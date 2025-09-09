Örnek sorgular

-- Tüm çalışanları listele
SELECT c.calisan_id, c.ad, c.soyad, p.pozisyon_adi, c.maas
FROM calisanlar c
JOIN pozisyonlar p ON c.pozisyon_id = p.pozisyon_id;

-- Belirli bir çalışanın izinlerini görüntüle
SELECT c.ad, c.soyad, i.izin_turu, i.baslangic_tarihi, i.bitis_tarihi
FROM calisanlar c
JOIN izinler i ON c.calisan_id = i.calisan_id
WHERE c.calisan_id = 1;

-- Maaş ortalaması ve performans değerlendirme raporu
SELECT p.pozisyon_adi, AVG(c.maas) AS ortalama_maas, AVG(per.puan) AS ortalama_performans
FROM calisanlar c
JOIN pozisyonlar p ON c.pozisyon_id = p.pozisyon_id
LEFT JOIN performans per ON c.calisan_id = per.calisan_id
GROUP BY p.pozisyon_adi;