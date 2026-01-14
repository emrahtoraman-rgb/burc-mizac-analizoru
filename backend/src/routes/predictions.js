import { Router } from "express";
import { db } from "../services/firestore.js";

const router = Router();

// Tahmin doğruluğunu kaydet
router.post("/confirm", async (req, res) => {
  try {
    const { prediction_id, confirmed } = req.body;
    if (!prediction_id || typeof confirmed !== "boolean") {
      return res.status(400).json({ error: "prediction_id ve confirmed zorunlu" });
    }

    if (db) {
      await db.collection("prediction_results").doc(prediction_id).update({
        confirmed,
        confirmed_at: new Date().toISOString()
      });
    }

    return res.json({ status: "success" });
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: "Sunucu hatası" });
  }
});

// Gizli admin erişimi – tüm kayıtları döndür (Filtre logic'ini sen ekleyebilirsin)
router.get("/admin/all", async (req, res) => {
  try {
    if (!db) {
      return res.json([]);
    }

    // Burada normalde bir auth / token kontrolü yaparsın.
    const snapshot = await db
      .collection("prediction_results")
      .orderBy("timestamp", "desc")
      .get();

    const records = snapshot.docs.map((d) => ({
      id: d.id,
      ...d.data()
    }));

    return res.json(records);
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: "Sunucu hatası" });
  }
});

export default router;



