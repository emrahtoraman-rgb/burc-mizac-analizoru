const ALL_BURCLAR = [
  "Koc",
  "Boga",
  "Ikizler",
  "Yengec",
  "Aslan",
  "Basak",
  "Terazi",
  "Akrep",
  "Yay",
  "Oglak",
  "Kova",
  "Balik"
];

/**
 * answers: [{ id: "Q001", answer: "E" | "H" }, ...]
 * questionPool: [{ id, pos_tags, neg_tags, weight, ... }, ...]
 */
export function scoreBurc(answers, questionPool) {
  const burcScores = {};
  ALL_BURCLAR.forEach((b) => (burcScores[b] = 0));

  answers.forEach(({ id, answer }) => {
    const soru = questionPool.find((q) => q.id === id);
    if (!soru) return;

    if (answer === "E") {
      (soru.pos_tags || []).forEach((b) => {
        burcScores[b] += soru.weight ?? 1;
      });
      (soru.neg_tags || []).forEach((b) => {
        burcScores[b] -= (soru.weight ?? 1) * 0.5;
      });
    }
  });

  const values = Object.values(burcScores);
  const maxScore = Math.max(...values);
  const normalized = {};
  Object.entries(burcScores).forEach(([burc, score]) => {
    normalized[burc] =
      maxScore > 0 ? Math.round((score / maxScore) * 100) : 0;
  });

  const sorted = Object.entries(normalized)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 3)
    .map(([burc, score], index) => ({
      burc,
      score,
      confidence: index === 0 ? "yüksek" : index === 1 ? "orta" : "düşük"
    }));

  return {
    top3: sorted,
    fullScores: normalized
  };
}



