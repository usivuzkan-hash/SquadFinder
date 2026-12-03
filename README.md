# SquadFinder – Flutter başlangıç projesi

Bu paket Android uygulamasının ilk çalışan arayüz prototipidir.

## İçerik
- Askerî temalı açılış ekranı
- Hesap oluşturma / giriş ekranı (şimdilik demo)
- Oyuncu keşfetme kartları
- Takım ilanları ve demo ilan oluşturma
- Profil ekranı ve temel oyuncu alanları
- Alt gezinme menüsü

## Android'de çalıştırma
1. Bilgisayara Flutter SDK ve Android Studio kur.
2. Bu klasörü Android Studio veya VS Code ile aç.
3. Terminalde `flutter create .` komutunu çalıştır.
4. Telefonu USB hata ayıklama ile bağla veya emülatör aç.
5. `flutter run` komutunu çalıştır.

APK oluşturmak için: `flutter build apk --release`
APK dosyası `build/app/outputs/flutter-apk/app-release.apk` konumunda oluşur.

## Önemli
Bu ilk sürüm arayüz prototipidir. Giriş, profil kaydı, çevrimiçi durumu, davetler, başvurular ve sohbet henüz gerçek sunucuya bağlı değildir. Gerçek çok kullanıcılı kullanım için güvenli kimlik doğrulama ve veritabanı (ör. Firebase) kurulmalıdır. Şifreler bu prototipte kaydedilmez.
