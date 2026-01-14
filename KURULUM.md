# Hızlı Kurulum Rehberi

## 1. Backend'i Başlat (Terminal 1)

```bash
cd backend
npm install
npm start
```

Backend `http://localhost:3000` adresinde çalışacaktır.

**Not:** Firebase olmadan da çalışır. Sadece tahminler kaydedilmez.

## 2. Flutter Uygulamasını Çalıştır

### Windows Desktop için:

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

### Android Emülatör için:

1. Android Studio'da bir emülatör başlatın

2. Emülatörü kontrol edin:
```bash
cd mobile
flutter devices
```

3. Android uygulamasını çalıştır:
```bash
flutter run
```

## Sorun Giderme

### Backend çalışmıyor:
- Port 3000 kullanımdaysa `.env` dosyasında `PORT` değerini değiştirin
- Node.js yüklü olduğundan emin olun: `node --version`

### Flutter desktop çalışmıyor:
- Visual Studio 2019+ yüklü olmalı
- Windows SDK yüklü olmalı
- Flutter desktop desteği aktif olmalı: `flutter config --enable-windows-desktop`

### Android emülatör çalışmıyor:
- Android Studio'da AVD Manager'dan emülatörü başlatın
- `flutter doctor` komutu ile Flutter kurulumunu kontrol edin

