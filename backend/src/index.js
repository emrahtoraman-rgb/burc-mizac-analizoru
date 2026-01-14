import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import answersRouter from "./routes/answers.js";
import predictionsRouter from "./routes/predictions.js";
import statsRouter from "./routes/stats.js";

dotenv.config();

const app = express();
app.use(cors());
app.use(express.json());

app.use("/answers", answersRouter);
app.use("/predictions", predictionsRouter);
app.use("/stats", statsRouter);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Backend listening on port ${PORT}`);
});

