# BurçMizaç Analizörü - Flutter Uygulaması

## Kurulum

### Gereksinimler
- Flutter SDK (3.0.0 veya üzeri)
- Dart SDK
- Windows desktop desteği için: Visual Studio 2019+ ve Windows SDK

### Windows Desktop için Kurulum

1. Flutter desktop desteğini etkinleştir:
```bash
flutter config --enable-windows-desktop
```

2. Bağımlılıkları yükle:
```bash
cd mobile
flutter pub get
```

3. Windows desktop uygulamasını çalıştır:
```bash
flutter run -d windows
```

### Android Emülatör için Kurulum

1. Android Studio'da bir emülatör oluşturun veya mevcut bir emülatörü başlatın

2. Emülatörün çalıştığını kontrol edin:
```bash
flutter devices
```

3. Android uygulamasını çalıştır:
```bash
flutter run -d <emulator-id>
```

veya sadece:
```bash
flutter run
```
(tek emülatör varsa otomatik seçilir)

## Backend Bağlantısı

Uygulama varsayılan olarak `http://localhost:3000` adresindeki backend'e bağlanır.

Backend'in çalıştığından emin olun:
```bash
cd ../backend
npm install
npm start
```

## Yapılandırma

Backend URL'ini değiştirmek için `lib/services/api_client.dart` dosyasındaki `baseUrl` değerini güncelleyin.

## Özellikler

- 🧠 Soru-Cevap Modu: 30+ soru ile burç/yükselen tahmini
- 📊 İstatistikler: Doğruluk oranları ve test sayıları
- 📂 Test Geçmişi: Lokal olarak kaydedilen test sonuçları
- 🔐 Gizli Panel: Admin erişimi için (hash tabanlı)

## Notlar

- Windows desktop versiyonunda Firebase opsiyoneldir
- Test sonuçları lokal olarak Hive database'de saklanır
- Backend bağlantısı olmadan da uygulama çalışabilir (offline mod)
