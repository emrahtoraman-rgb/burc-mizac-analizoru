# Backend - BurçMizaç Analizörü

## Kurulum

1. Node.js yüklü olmalı (v18 veya üzeri)

2. Bağımlılıkları yükle:
```bash
npm install
```

3. (Opsiyonel) `.env` dosyası oluştur:
```bash
# .env dosyası oluştur ve aşağıdakileri ekle:
PORT=3000
GOOGLE_APPLICATION_CREDENTIALS=./path/to/serviceAccountKey.json
```

**Not:** Firebase opsiyoneldir. `.env` dosyası olmadan da backend çalışır, ancak kayıtlar saklanmaz.

## Çalıştırma

### Windows PowerShell:
```powershell
npm start
```
veya
```powershell
.\start.bat
```

### Windows CMD:
```cmd
npm start
```
veya
```cmd
start.bat
```

### Linux/Mac:
```bash
npm start
```
veya
```bash
chmod +x start.sh
./start.sh
```

Backend varsayılan olarak `http://localhost:3000` adresinde çalışacaktır.

## Firebase (Opsiyonel)

Firebase kullanmak istiyorsanız:
1. Firebase Console'dan service account key indirin
2. `.env` dosyasında `GOOGLE_APPLICATION_CREDENTIALS` yolunu belirtin
3. Backend'i yeniden başlatın

Firebase yoksa backend yine de çalışır, sadece tahminler kaydedilmez.

## API Endpoints

- `POST /answers` - Cevap gönder ve tahmin al
  - Request: `{ user_id?, user_name?, location?, test_type, answers: [{id, answer}] }`
  - Response: `{ prediction_id?, predicted, confidence, top3, fullScores }`

- `POST /predictions/confirm` - Tahmin doğruluğunu kaydet
  - Request: `{ prediction_id, confirmed: boolean }`

- `GET /stats` - İstatistikleri getir
  - Response: `{ BurçTahmini: {...}, YükselenTahmini: {...} }`

- `GET /predictions/admin/all` - Tüm kayıtları getir (admin)

