İHA FİLO YÖNETİM SİSTEMİ PROJESİ
1. Proje Ne Hakkında?
Bu projede, bir İHA filosunun tüm uçuş kayıtlarını, hangi personelin hangi görevde çalıştığını ve İHA'ların anlık konumlarını takip edebileceğimiz bir yönetim paneli hazırladım. Sistem hem veritabanı üzerinden veri çekiyor hem de yeni personel eklememize izin veriyor.

2. Projede Neleri Kullandım?
Veritabanı: Verileri saklamak ve tetikleyicilerle (trigger) otomatize etmek için MySQL kullandım.

Arka Plan: Veritabanı ile web sitesi arasındaki köprüyü kurmak için Python (Flask) kullandım.

Arayüz: Sitenin tasarımı için HTML, CSS ve JavaScript kullandım. Ayrıca harita ve grafik kütüphanelerinden yararlandım.

3. Dosya Listesi
iha_proje_veritabani.sql: Veritabanındaki tabloları, triggerları ve örnek verileri içeren yedek dosyası.

app.py: Veritabanı bağlantısını yapan Python kodlarım.

index.html: Web sitemin arayüz dosyası.

4. Sistem Nasıl Çalıştırılır?
Sistemi sorunsuz çalıştırmak için şu sırayı takip etmeniz yeterlidir:

Veritabanı: Önce MySQL Workbench üzerinden iha_proje_veritabani.sql dosyasını import ederek tabloları ve hazır verileri oluşturun.

Sunucu: Ardından app.py dosyasını çalıştırarak veritabanı bağlantısını aktif hale getirin.

Arayüz: En son index.html dosyasını tarayıcıda açarak paneli kullanmaya başlayabilirsiniz.

