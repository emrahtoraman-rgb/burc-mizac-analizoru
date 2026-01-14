import crypto from "crypto";

export function hashName(name) {
  return crypto.createHash("sha256").update(name, "utf8").digest("hex");
}



