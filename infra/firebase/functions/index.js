const functions = require("firebase-functions");
const admin = require("firebase-admin");
const { spawn } = require("child_process");

if (!admin.apps.length) {
  admin.initializeApp();
}
const db = admin.firestore();

exports.updateCentralModel = functions.pubsub
  .schedule("every 6 hours")
  .onRun(async () => {
    const snapshot = await db.collection("prediction_results").get();
    const data = [];

    snapshot.forEach((doc) => {
      const d = doc.data();
      if (d.confirmed === true && Array.isArray(d.answers)) {
        // answers: [{id, answer}] -> sadece E/H vektörüne çevirme backend tarafına ait
        const vector = d.answers.map((a) => (a.answer === "E" ? 1 : 0));
        data.push({
          answers: vector,
          label: d.predicted
        });
      }
    });

    // Python scriptini çağır
    await new Promise((resolve, reject) => {
      const py = spawn("python3", ["ml/train_model_tflite.py"], {
        cwd: "/workspace" // deployment ortamına göre değişir
      });

      py.stdin.write(JSON.stringify(data));
      py.stdin.end();

      let output = "";
      py.stdout.on("data", (chunk) => {
        output += chunk.toString();
      });

      py.stderr.on("data", (errChunk) => {
        console.error("Python error:", errChunk.toString());
      });

      py.on("close", async (code) => {
        if (code !== 0) {
          return reject(new Error("Python exited with code " + code));
        }
        const encodedModel = output.trim();
        await db.collection("central_model_meta").doc("latest").set({
          version: Date.now(),
          model: encodedModel,
          updated_at: new Date().toISOString()
        });
        resolve();
      });
    });

    return null;
  });



