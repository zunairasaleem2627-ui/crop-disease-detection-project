"""
CROP DISEASE DETECTION - Flask Backend API
Endpoints:
  POST /api/predict     → Disease prediction from image
  GET  /api/diseases    → All diseases list
  GET  /api/disease/<name> → Specific disease info
"""

import os
import json
import base64
import numpy as np
from io import BytesIO
from PIL import Image
import tensorflow as tf
from flask import Flask, request, jsonify
from flask_cors import CORS
from database import get_disease_info, get_all_diseases

app = Flask(__name__)

# ─── CORS (allow your Vercel frontend) ────────────────────────────────────────
ALLOWED_ORIGINS = os.environ.get(
    'ALLOWED_ORIGINS',
    'http://localhost:3000'   # fallback for local dev
).split(',')

CORS(app, origins=ALLOWED_ORIGINS, supports_credentials=True)

# ─── LOAD MODEL ───────────────────────────────────────────────────────────────
MODEL_PATH = os.path.join(os.path.dirname(__file__), '../model/best_model.h5')
CLASS_NAMES_PATH = os.path.join(os.path.dirname(__file__), '../model/class_names.json')

print("🔄 Loading AI model...")
try:
    model = tf.keras.models.load_model(MODEL_PATH)
    with open(CLASS_NAMES_PATH, 'r') as f:
        class_names = json.load(f)
    print(f"✅ Model loaded! Classes: {len(class_names)}")
except Exception as e:
    print(f"⚠️ Model loading error: {e}")
    model = None
    class_names = {}

IMG_SIZE = 224

# ─── HELPER FUNCTIONS ─────────────────────────────────────────────────────────
def preprocess_image(image_data):
    """Preprocess image for CNN prediction"""
    if isinstance(image_data, str):
        if ',' in image_data:
            image_data = image_data.split(',')[1]
        image_bytes = base64.b64decode(image_data)
        img = Image.open(BytesIO(image_bytes))
    else:
        img = Image.open(image_data)

    img = img.convert('RGB')
    img = img.resize((IMG_SIZE, IMG_SIZE))
    img_array = np.array(img) / 255.0
    img_array = np.expand_dims(img_array, axis=0)
    return img_array

def format_disease_name(raw_name):
    """Format class name to readable disease name"""
    parts = raw_name.replace('___', ' - ').replace('_', ' ')
    return parts.title()

# ─── ROUTES ───────────────────────────────────────────────────────────────────

@app.route('/', methods=['GET'])
def home():
    return jsonify({
        "message": "🌿 Crop Disease Detection API is running!",
        "version": "1.0.0",
        "endpoints": {
            "predict": "POST /api/predict",
            "diseases": "GET /api/diseases",
            "disease_info": "GET /api/disease/<name>",
            "health": "GET /api/health"
        }
    })

@app.route('/api/predict', methods=['POST'])
def predict():
    """
    Predict disease from leaf image
    Accepts: JSON with 'image' (base64) or multipart form file
    Returns: disease name, confidence, symptoms, treatment
    """
    if model is None:
        return jsonify({"error": "Model not loaded. Please train the model first."}), 503

    try:
        if request.is_json:
            data = request.get_json()
            if 'image' not in data:
                return jsonify({"error": "No image provided"}), 400
            img_array = preprocess_image(data['image'])
        elif 'file' in request.files:
            file = request.files['file']
            img_array = preprocess_image(file)
        else:
            return jsonify({"error": "No image found in request"}), 400

        # Run prediction
        predictions = model.predict(img_array, verbose=0)[0]
        top_idx = np.argmax(predictions)
        confidence = float(predictions[top_idx])

        raw_name = class_names.get(str(top_idx), "Unknown")
        disease_name = format_disease_name(raw_name)
        is_healthy = 'healthy' in raw_name.lower()

        # Top 3 predictions
        top3_idx = np.argsort(predictions)[-3:][::-1]
        top3 = [
            {
                "disease": format_disease_name(class_names.get(str(i), "Unknown")),
                "confidence": round(float(predictions[i]) * 100, 2)
            }
            for i in top3_idx
        ]

        disease_info = get_disease_info(raw_name)

        return jsonify({
            "success": True,
            "prediction": {
                "disease_name": disease_name,
                "raw_class": raw_name,
                "confidence": round(confidence * 100, 2),
                "is_healthy": is_healthy,
                "top3_predictions": top3
            },
            "disease_info": disease_info
        })

    except Exception as e:
        return jsonify({"error": str(e)}), 500


@app.route('/api/diseases', methods=['GET'])
def diseases():
    """Get all diseases from database"""
    try:
        all_diseases = get_all_diseases()
        return jsonify({
            "success": True,
            "count": len(all_diseases),
            "diseases": all_diseases
        })
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@app.route('/api/disease/<disease_name>', methods=['GET'])
def disease_detail(disease_name):
    """Get specific disease details"""
    try:
        info = get_disease_info(disease_name)
        if info:
            return jsonify({"success": True, "disease": info})
        return jsonify({"error": "Disease not found"}), 404
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@app.route('/api/health', methods=['GET'])
def health_check():
    return jsonify({
        "status": "healthy",
        "model_loaded": model is not None,
        "classes": len(class_names)
    })


# ─── ENTRY POINT ──────────────────────────────────────────────────────────────
if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    debug = os.environ.get('FLASK_ENV', 'production') != 'production'
    app.run(host='0.0.0.0', port=port, debug=debug)