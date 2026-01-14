import admin from "firebase-admin";
import { readFileSync } from "fs";

const credsPath = process.env.GOOGLE_APPLICATION_CREDENTIALS;

let db = null;

if (!admin.apps.length && credsPath) {
  try {
    const serviceAccount = JSON.parse(readFileSync(credsPath, "utf8"));
    admin.initializeApp({
      credential: admin.credential.cert(serviceAccount)
    });
    db = admin.firestore();
    console.log("Firebase başarıyla başlatıldı");
  } catch (err) {
    console.warn("Firebase başlatılamadı (opsiyonel):", err.message);
    console.warn("Backend Firebase olmadan çalışacak - kayıtlar saklanmayacak");
  }
} else if (!credsPath) {
  console.warn("GOOGLE_APPLICATION_CREDENTIALS tanımlı değil. Firebase kullanılamıyor (opsiyonel)");
}

export { db };

