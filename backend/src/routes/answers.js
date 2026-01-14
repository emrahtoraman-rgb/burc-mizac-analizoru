import { Router } from "express";
import { db } from "../services/firestore.js";
import { scoreBurc } from "../scoring_engine.js";
import { hashName } from "../services/hash.js";
import questions from '../../data/questions.json' assert { type: 'json' };

const router = Router();

// Basit soru havuzu yüklendi (düzenlemek için `backend/data/questions.json`'ı güncelleyin)
const QUESTION_POOL = questions;

router.post("/", async (req, res) => {
  try {
    const { user_id, user_name, location, test_type, answers } = req.body;

    if (!answers || !Array.isArray(answers) || answers.length === 0) {
      return res.status(400).json({ error: "answers zorunludur" });
    }

    const result = scoreBurc(answers, QUESTION_POOL);
    const predicted = result.top3[0]?.burc ?? null;
    const confidence = result.top3[0]?.confidence ?? "bilinmiyor";

    const user_name_hash = user_name ? hashName(user_name) : null;

    let predictionId = null;
    if (db) {
      try {
        // Tahmin kaydını prediction_results içine ekleyelim (confirmed daha sonra set edilecek)
        const docRef = await db.collection("prediction_results").add({
          user_id: user_id ?? null,
          user_name_hash,
          location: location ?? null,
          test_type: test_type ?? "Bilinmiyor",
          answers,
          predicted,
          confirmed: null,
          timestamp: new Date().toISOString()
        });
        predictionId = docRef.id;
      } catch (err) {
        console.error("Firestore kayıt hatası (opsiyonel):", err);
        // Firebase yoksa devam et
      }
    }

    return res.json({
      prediction_id: predictionId,
      predicted,
      confidence,
      top3: result.top3,
      fullScores: result.fullScores
    });
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: "Sunucu hatası" });
  }
});

export default router;



