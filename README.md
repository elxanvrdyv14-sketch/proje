Flutter Görev ve Kategori Yönetimi Uygulaması

Bu uygulama, günlük görevleri ve projeleri öncelik sırasına koymayı, renklendirilmiş kategorilere ayırmayı ve iş akışını tek noktadan yönetmeyi sağlayan mobil tabanlı bir verimlilik aracıdır.


Proje Ne İşe Yarar?

Görev Planlama: Yapılacak işleri başlık, detaylı açıklama ve bitiş tarihi ekleyerek takip etmeyi sağlar.

Kategori Yönetimi: İş, kişisel veya acil gibi süreçleri renkli etiketlerle birbirinden ayırır.

Anlık Durum Güncelleme: Tamamlanan görevleri işaretleyerek süreç takibini kolaylaştırır.


Kimler İçin Uygun?

Geliştiriciler ve Tasarımcılar: Günlük iş yükünü ve proje aşamalarını düzenli tutmak isteyenler.

Öğrenciler: Ödev, proje ve sınav takvimini kategorize ederek yönetmek isteyenler.

Flutter Öğrenenler: State izolasyonu, diyalog pencereleri ve form yönetimi gibi teknik konuları incelemek isteyenler.


Teknik Detaylar ve Mimari

State İzolasyonu: Modal bottom sheet ve AlertDialog yapıları içindeki render gecikmelerini önlemek amacıyla StatefulBuilder tercih edilmiştir.

Veri Bütünlüğü: Model seviyesinde mutable ve immutable alanlar ayrılarak çalışma anında güvenli veri aktarımı sağlanmıştır.

Performans: Sadece değişen form elemanlarının yeniden çizilmesini sağlayan lokal state kurgusu yapılmıştır.


Kullanılan Teknolojiler

Framework: Flutter SDK
Dil: Dart
Bileşenler: StatefulBuilder, DropdownButtonFormField, Custom Form Validation, OOP Data Modeling


Kurulum ve Çalıştırma

1. Depoyu klonlayın:
git clone https://github.com/elhan-code/flutter-gorev-takibi.git

2. Proje dizinine gidin:
cd flutter-gorev-takibi

3. Paketleri yükleyin ve çalıştırın:
flutter pub get
flutter run
