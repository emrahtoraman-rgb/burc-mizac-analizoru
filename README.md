# BurçMizaç Analizörü

Marifetname temelli burç ve yükselen analiz uygulaması. Flutter mobil/desktop uygulaması ve Node.js backend içerir.

## Proje Yapısı

```
burc-mizac-analizoru/
├── backend/          # Node.js Express API
├── mobile/           # Flutter uygulaması (Windows desktop + Android)
├── ml/              # TensorFlow Lite model eğitimi
└── infra/           # Firebase yapılandırması
```

## Hızlı Başlangıç

### 1. Backend'i Başlat

```bash
cd backend
npm install
npm start
```

Backend `http://localhost:3000` adresinde çalışacaktır.

**Not:** Firebase için `.env` dosyası oluşturmanız gerekebilir:
```env
PORT=3000
GOOGLE_APPLICATION_CREDENTIALS=./path/to/serviceAccountKey.json
```

### 2. Flutter Uygulamasını Çalıştır

#### Windows Desktop:
```bash
cd mobile
flutter pub get
flutter run -d windows
```

#### Android Emülatör:
```bash
cd mobile
flutter pub get
flutter run -d <emulator-id>
```

## Detaylı Kurulum

- [Backend Kurulum](./backend/README.md)
- [Flutter Uygulama Kurulum](./mobile/README.md)

## Özellikler

- ✅ Soru-cevap tabanlı burç/yükselen tahmini
- ✅ Doğruluk istatistikleri
- ✅ Test geçmişi
- ✅ Windows desktop desteği
- ✅ Android desteği
- ✅ Offline çalışma (lokal kayıtlar)

## Teknolojiler

- **Backend:** Node.js, Express, Firebase Admin SDK
- **Frontend:** Flutter (Windows desktop + Android)
- **Veritabanı:** Firebase Firestore, Hive (lokal)
- **ML:** TensorFlow Lite (opsiyonel)

## Geliştirme

1. Backend'i ayrı bir terminalde çalıştırın
2. Flutter uygulamasını Windows desktop veya Android emülatörde çalıştırın
3. Uygulama backend'e otomatik olarak bağlanacaktır

## Lisans

Bu proje eğitim amaçlıdır.

