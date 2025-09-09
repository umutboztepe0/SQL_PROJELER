-- Üye verileri
INSERT INTO uyeler (ad, soyad, email, telefon, adres) VALUES
('Ahmet', 'Yılmaz', 'ahmet@example.com', '05051234567', 'Ankara'),
('Ayşe', 'Demir', 'ayse@example.com', '05321234567', 'İstanbul'),
('Mehmet', 'Kara', 'mehmet@example.com', '05431234567', 'İzmir');

-- Kitap verileri
INSERT INTO kitaplar (kitap_adi, yazar, yayin_yili, stok) VALUES
('Suç ve Ceza', 'Fyodor Dostoyevski', 1866, 5),
('Sefiller', 'Victor Hugo', 1862, 3),
('Nutuk', 'Mustafa Kemal Atatürk', 1927, 7),
('Simyacı', 'Paulo Coelho', 1988, 4);

-- Ödünç kitap verileri
INSERT INTO odunc (uye_id, kitap_id, alis_tarihi, teslim_tarihi, durum) VALUES
(1, 1, '2025-09-01', '2025-09-15', 'Teslim Edilmedi'),
(2, 2, '2025-09-02', '2025-09-16', 'Teslim Edildi'),
(3, 3, '2025-09-03', '2025-09-17', 'Teslim Edilmedi');