# Mini Katalog

Flutter ve Dart ile hazırlanmış eğitim amaçlı mini ürün katalog uygulaması. Proje Android ve iOS platform klasörlerini içerir. Ürünler yerel JSON dosyasından yüklenir; arama, kategori filtresi, GridView ürün kartları, ürün detay sayfası, Navigator rotaları ve sepet simülasyonu bulunur. Gerçek ödeme veya sunucu bağlantısı yoktur. Ek Flutter paketi kullanılmamıştır.

## SDK sürümleri
- Flutter: **3.50.1 (stable)**
- Dart: **3.14.0** (Flutter SDK ile birlikte gelir)

## Gereksinimler
- Flutter SDK 3.50.1
- Visual Studio Code
- Android Studio ve Android Emulator veya fiziksel Android cihaz

## Çalıştırma
1. `mini_katalog_full` klasörünü Visual Studio Code ile aç.
2. `Terminal > New Terminal` menüsünden terminal aç.
3. `flutter pub get` komutunu çalıştır.
4. Android Studio'dan bir emulator başlat veya USB hata ayıklaması açık Android telefonunu bağla.
5. `flutter run` komutunu çalıştır. Birden fazla cihaz bağlıysa `flutter devices` ile listeden cihaz kimliğini görüp `flutter run -d CIHAZ_KIMLIGI` yaz.

## iOS
Projede iOS klasörü de bulunur. iOS simulator veya gerçek iPhone üzerinde derlemek için macOS ve Xcode gerekir. Windows'ta Android emulator ya da Android cihaz ile çalıştırabilirsin.

## Proje yapısı
- `lib/main.dart`: uygulama başlangıcı, Material tema, named routes ve sepet state'i
- `lib/models/product.dart`: ürün modeli ile `fromJson` / `toJson`
- `lib/services/catalog_service.dart`: JSON asset dosyasını okuma
- `lib/screens/home_screen.dart`: arama, kategori filtresi ve `GridView`
- `lib/screens/product_detail_screen.dart`: ürün detayları ve sepete ekleme
- `lib/screens/cart_screen.dart`: sepet, ürün silme ve toplam tutar
- `assets/products.json`: örnek ürün verileri
- `android/`, `ios/`: Flutter platform proje dosyaları

## Ürünleri düzenleme
`assets/products.json` dosyasındaki ürün kayıtlarını değiştir. Yeni alan eklediğinde `lib/models/product.dart` dosyasındaki `fromJson` ve `toJson` fonksiyonlarını da güncelle. Kartların renk ve ikonları mevcut `color` ve `icon` alanlarına göre gösterilir.

## Teslim
1. Flutter sürümünü `flutter --version` komutuyla öğren.
2. Bu bilgiyi README'ye ekle.
3. Uygulamayı Android emulator veya telefon üzerinde açıp ana ekran, detay ve sepet ekran görüntülerini al.
4. Bu proje klasörünü GitHub'da public bir repository'ye yükle ve README'ye repository URL'ini ekle.
