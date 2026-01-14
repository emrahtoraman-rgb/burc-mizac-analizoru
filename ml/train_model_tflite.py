import json
import sys
import tempfile
import numpy as np
import tensorflow as tf
from tensorflow import keras
import base64

"""
stdin'den şöyle bir JSON alacağını varsayıyoruz:

[
  {
    "answers": [1,0,1,1,...],
    "label": "Yengec"
  },
  ...
]

Çıktı olarak base64 kodlu .tflite modelini stdout'a yazar.
"""

BURCLAR = [
    "Koc", "Boga", "Ikizler", "Yengec", "Aslan", "Basak",
    "Terazi", "Akrep", "Yay", "Oglak", "Kova", "Balik"
]
burc_to_index = {b: i for i, b in enumerate(BURCLAR)}

def main():
    raw = sys.stdin.read()
    data = json.loads(raw)

    X = np.array([d["answers"] for d in data], dtype=np.float32)
    y_idx = np.array([burc_to_index[d["label"]] for d in data], dtype=np.int32)

    num_features = X.shape[1]
    num_classes = len(BURCLAR)

    model = keras.Sequential(
        [
            keras.layers.Input(shape=(num_features,)),
            keras.layers.Dense(32, activation="relu"),
            keras.layers.Dense(32, activation="relu"),
            keras.layers.Dense(num_classes, activation="softmax"),
        ]
    )

    model.compile(
        optimizer="adam", loss="sparse_categorical_crossentropy", metrics=["accuracy"]
    )

    model.fit(X, y_idx, epochs=15, batch_size=32, verbose=0)

    # Geçici Keras modelini .h5 kaydet
    with tempfile.NamedTemporaryFile(suffix=".h5") as tmp_h5:
        model.save(tmp_h5.name)
        converter = tf.lite.TFLiteConverter.from_keras_model(model)
        tflite_model = converter.convert()

    encoded = base64.b64encode(tflite_model).decode("utf-8")
    sys.stdout.write(encoded)


if __name__ == "__main__":
    main()



