import { Router } from "express";
import { db } from "../services/firestore.js";

const router = Router();

router.get("/", async (_req, res) => {
  try {
    const stats = {
      Burç: { total: 0, correct: 0 },
      Yükselen: { total: 0, correct: 0 }
    };

    if (db) {
      const snapshot = await db.collection("prediction_results").get();
      snapshot.forEach((doc) => {
        const data = doc.data();
        const t = data.test_type;
        const confirmed = data.confirmed;

        if (!stats[t]) return;
        stats[t].total += 1;
        if (confirmed === true) {
          stats[t].correct += 1;
        }
      });
    }

    const makeBlock = (label) => ({
      ToplamTest: stats[label].total,
      DoğruTahmin: stats[label].correct,
      DoğrulukOranı:
        stats[label].total > 0
          ? `${((stats[label].correct / stats[label].total) * 100).toFixed(1)}%`
          : "0.0%"
    });

    return res.json({
      BurçTahmini: makeBlock("Burç"),
      YükselenTahmini: makeBlock("Yükselen")
    });
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: "Sunucu hatası" });
  }
});

export default router;



