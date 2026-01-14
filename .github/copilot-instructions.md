<!--
Short, actionable guidance for AI coding agents working on BurçMizaç Analizörü.
Keep instructions brief and reference concrete files/lines where possible.
-->

# Copilot / AI Guidance — BurçMizaç Analizörü 🔧

Summary
- Small monorepo with two main runtime components: a Node.js Express backend and a Flutter mobile/desktop client. An optional Firebase backend and a small Python ML pipeline are used for model training.

Quick pointers (most important first)
- To run the backend locally: `cd backend` → `npm install` → `npm start` (or `./start.sh` / `start.bat`). See `backend/README.md` and `backend/package.json`.
- The backend is ESM (`"type":"module"`) and expects Node >= 18. Env var `GOOGLE_APPLICATION_CREDENTIALS` enables Firebase (optional).
- The Flutter app uses Hive for local storage and expects `flutter pub get` then `flutter run -d windows` (or Android emulator). Backend base URL is set in `mobile/lib/services/api_client.dart`. Note: Android emulator uses `10.0.2.2` to reach host `localhost`.
- The model training script reads JSON from stdin and writes a base64-encoded TFLite model to stdout: `ml/train_model_tflite.py` (used by the Firebase Cloud Function in `infra/firebase/functions/index.js`).

Architecture & core patterns
- Backend (Node/Express)
  - Entrypoint: `backend/src/index.js` — registers routers: `/answers`, `/predictions`, `/stats`.
  - Scoring logic: `backend/src/scoring_engine.js` — collects weighted pos/neg tags, normalizes by max score, returns `top3` and `fullScores`.
  - Question pool (canonical source for questions) currently embedded in `backend/src/routes/answers.js` as `QUESTION_POOL` (simple array). When adding questions, update this file.
  - Firestore integration is optional; `backend/src/services/firestore.js` exports `db` or null depending on `GOOGLE_APPLICATION_CREDENTIALS`. Code paths check `if (db)`.

- Mobile (Flutter)
  - Entrypoint: `mobile/lib/main.dart` — initializes Firebase (platform-specific), Hive local storage and attempts `ModelSync.checkAndUpdateModel()`.
  - API client: `mobile/lib/services/api_client.dart` — uses `baseUrl` constant. Important: Android emulator uses `10.0.2.2`; change `baseUrl` for real devices.
  - Local persistence: `mobile/lib/services/local_storage.dart` — saves tests and sync metadata to Hive box `tests`.
  - Admin/secret panel: `mobile/lib/screens/secret_panel.dart` checks SHA256 of an input name against a build-time constant `_storedAdminHash` (placeholder in file) — this is how admin UI is gated.

ML & Infra notes
- Training script: `ml/train_model_tflite.py` reads JSON array (answers vectors + label), trains a small Keras model, converts to TFLite and outputs base64. The Firebase Pub/Sub function `infra/firebase/functions/index.js` collects confirmed records, spawns the Python script, and stores `central_model_meta/latest` as `{ version, model: <base64> }`.
- The Cloud Function assumes `python3` is available and uses `cwd: "/workspace"` — be explicit about environment in deployment manifests.

Developer workflows & gotchas
- Running without Firebase: omit or leave `GOOGLE_APPLICATION_CREDENTIALS` unset — the backend prints a warning and continues; write code to tolerate `db === null` (already present).
- Android emulator → host mapping: `mobile/lib/services/api_client.dart` uses `http://10.0.2.2:3000` (important for debugging on emulator).
- Admin secret: to enable the secret panel, replace `_storedAdminHash` in `mobile/lib/screens/secret_panel.dart` with `sha256(name)` produced at build-time. No server-side admin auth implemented.
- `infra/firebase/functions/index.js` spawns the training script and expects the script to write base64 model to stdout. Be defensive — handle large outputs and errors.

Codebase-specific conventions
- Minimal external dependencies; Firebase is considered optional — code frequently checks `if (db)` and proceeds if missing. Prefer non-fatal degradation.
- Scoring uses explicit positive/negative tags per question and a numeric `weight`. See `backend/src/scoring_engine.js` for concrete implementation.
- Prediction persistence: records are stored in `prediction_results` with `confirmed` flag set later by `/predictions/confirm`.

Areas for AI help (good-first tasks / examples)
- Add / refactor unit tests for `scoreBurc` in `backend/src/scoring_engine.js` to codify scoring semantics.
- Move `QUESTION_POOL` out of `answers.js` into `backend/data/questions.json` and load it to make it editable without code changes.
- Fix/improve API client in `mobile/lib/services/api_client.dart` (there is a malformed `getAccuracyStats` implementation and misplaced lines). Example fix: implement `getAccuracyStats()` to `await http.get(Uri.parse('$baseUrl/stats'))` and return parsed JSON.
- Add defensive parsing and size limits when the Cloud Function reads base64 model from stdout; log and surface errors.

Quick fixes & code snippets (copy/paste-ready)

- Fix `getAccuracyStats()` in `mobile/lib/services/api_client.dart`:

```dart
static Future<Map<String, dynamic>> getAccuracyStats() async {
  final resp = await http.get(Uri.parse("$baseUrl/stats"));
  if (resp.statusCode >= 400) throw Exception("getAccuracyStats hata: ${resp.body}");
  return jsonDecode(resp.body) as Map<String, dynamic>;
}
```

- Minimal Jest test for `scoreBurc` (`backend/test/scoring_engine.test.js`):

```javascript
import { scoreBurc } from '../src/scoring_engine.js';

test('scoreBurc basic ranking', () => {
  const pool = [{ id: 'Q1', pos_tags: ['Koc'], weight: 1 }];
  const result = scoreBurc([{ id: 'Q1', answer: 'E' }], pool);
  expect(result.top3[0].burc).toBe('Koc');
});
```

- Externalize `QUESTION_POOL` example (move to `backend/data/questions.json` and load):

```javascript
// backend/src/routes/answers.js
import questions from '../../data/questions.json' assert { type: 'json' };
const QUESTION_POOL = questions;
```

- Example API requests (curl):

```bash
curl -X POST http://localhost:3000/answers -H 'Content-Type: application/json' \
  -d '{"test_type":"Burç","answers":[{"id":"Q001","answer":"E"}]}'

curl http://localhost:3000/stats
```

Known issues & notes
- `mobile/lib/services/api_client.dart` currently has a broken `getAccuracyStats()` and stray lines after the class — fix before using in production.
- `mobile/lib/screens/secret_panel.dart` uses a build-time `_storedAdminHash` placeholder; use `sha256(name)` and inject at build time to enable admin panel.
- The Cloud Function (`infra/firebase/functions/index.js`) assumes `python3` and will stream a base64-encoded TFLite model through stdout — watch for large outputs and memory issues.

PR / review tips
- Keep changes small and focused: one bugfix or one refactor per PR.
- Include a short test that demonstrates the expected behavior when possible (see scoring test example above).
- If adding Firebase-dependent behavior, make it optional and ensure code works without `GOOGLE_APPLICATION_CREDENTIALS` set.

When you make changes, check these files first:
- Backend: `backend/src/scoring_engine.js`, `backend/src/routes/answers.js`, `backend/src/services/firestore.js`, `backend/package.json`.
- Mobile: `mobile/lib/services/api_client.dart`, `mobile/lib/screens/secret_panel.dart`, `mobile/lib/services/local_storage.dart`.
- ML / Infra: `ml/train_model_tflite.py`, `infra/firebase/functions/index.js`, `ml/requirements.txt`.

Search keywords for quick navigation
- "QUESTION_POOL", "scoreBurc", "prediction_results", "central_model_meta", "_storedAdminHash", "10.0.2.2".

If anything above is ambiguous or you'd like the instructions to emphasize other tasks (e.g., adding CI, tests, or linting), tell me which areas to expand and I will iterate. ✅
