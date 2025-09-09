# İnsan Kaynakları Yönetim Sistemi (HRMS)

*Tech Stack:* MySQL  

## Proje Açıklaması
Bu proje, bir şirketin çalışanlarını, pozisyonlarını, izinlerini ve performans değerlendirmelerini yönetmek için tasarlanmış bir SQL tabanlı İnsan Kaynakları Yönetim Sistemi’dir. 
Yeni mezun bir yazılım mühendisi olarak bu proje, veritabanı tasarımı ve SQL sorgulama yetkinliğimi göstermek amacıyla hazırlandı.

## Tablolar
- *calisanlar*: Çalışan bilgileri
- *pozisyonlar*: Pozisyon ve departman bilgileri
- *izinler*: Çalışan izinleri
- *performans*: Performans değerlendirmeleri

## Dosyalar
1. 01_create_database.sql – Veritabanını oluşturur.
2. 02_create_tables.sql – Tabloların yapısı.
3. 03_insert_data.sql – Örnek veri ekleme.
4. 04_queries.sql – Örnek sorgular ve raporlar.

## Örnek Sorgular
- Tüm çalışanları ve pozisyonlarını listeleme
- Çalışan bazlı izinleri görüntüleme
- Maaş ortalaması ve performans değerlendirme raporu

## Kurulum
1. MySQL Workbench veya phpMyAdmin kullanarak SQL dosyalarını sırayla çalıştırın:
   ```sql
   01_create_database.sql
   02_create_tables.sql
   03_insert_data.sql
   04_queries.sql