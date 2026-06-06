# 🌿 CropGuard AI - Crop Disease Detection System

> AI-powered crop disease detection using CNN (MobileNetV2 / LONS Transfer Learning)
> Detects 38 disease classes with 85-95% accuracy

---

## 📁 Project Structure

```
crop_disease_app/
├── model/
│   ├── train_model.py          ← CNN/LONS model training script
│   ├── best_model.h5           ← Saved trained model (generated after training)
│   └── class_names.json        ← Disease class mapping (generated after training)
├── backend/
│   ├── app.py                  ← Flask REST API
│   ├── database.py             ← MySQL connection + disease data
│   └── requirements.txt        ← Python dependencies
├── frontend/
│   ├── src/
│   │   ├── App.jsx             ← Main React component
│   │   └── index.js            ← Entry point
│   ├── public/
│   │   ├── index.html          ← HTML with Tailwind CDN
│   │   └── manifest.json       ← PWA manifest
│   ├── package.json
│   └── .env                    ← API URL config
└── database/
    └── setup_database.sql      ← Database setup script
```

---

## 🚀 STEP-BY-STEP SETUP

### STEP 1: Install Prerequisites
```bash
# Python 3.8+
python --version

# Node.js 16+
node --version

# MySQL 8.0
mysql --version
```

### STEP 2: Download Dataset
1. Go to: https://www.kaggle.com/datasets/emmarex/plantdisease
2. Download PlantVillage dataset
3. Extract to: `crop_disease_app/dataset/`

Expected structure:
```
dataset/
├── Apple___Apple_scab/
├── Apple___Black_rot/
├── Tomato___Late_blight/
├── ... (38 folders total)
```

### STEP 3: Train the Model
```bash
cd crop_disease_app/model

# Install Python packages
pip install tensorflow pillow numpy matplotlib scikit-learn

# Start training (takes 2-6 hours depending on GPU/CPU)
python train_model.py
```

After training you'll see:
- `best_model.h5` ← trained model
- `class_names.json` ← class mapping
- `training_history.png` ← accuracy/loss graphs

### STEP 4: Setup MySQL Database
```bash
# Login to MySQL
mysql -u root -p

# Run setup script
source crop_disease_app/database/setup_database.sql

# Verify
SELECT COUNT(*) FROM crop_disease_db.diseases;
# Should show: 38
``` 

### STEP 5: Configure Backend
```bash
cd crop_disease_app/backend

# Install Python packages
pip install -r requirements.txt

# Update database credentials in database.py or set environment variables:
export DB_HOST=localhost
export DB_USER=root
export DB_PASSWORD=your_mysql_password
export DB_NAME=crop_disease_db
```

### STEP 6: Start Flask Backend
```bash
cd crop_disease_app/backend
python app.py
```

You should see:
```
✅ Model loaded! Classes: 38
* Running on http://localhost:5000
```

Test it:
```bash
curl http://localhost:5000/api/health
# Should return: {"model_loaded": true, "classes": 38}
```

### STEP 7: Start React Frontend
```bash
cd crop_disease_app/frontend

# Install packages
npm install

# Start development server
npm start
```

Browser will open: http://localhost:3000 🎉

---

## 🧪 Testing the API

### Test prediction (Postman or curl):
```bash
# Convert image to base64 and test
curl -X POST http://localhost:5000/api/predict \
  -H "Content-Type: application/json" \
  -d '{"image": "base64_encoded_image_here"}'
```

### Get all diseases:
```bash
curl http://localhost:5000/api/diseases
```

---

## 🌐 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/health` | Health check |
| POST | `/api/predict` | Predict disease from image |
| GET | `/api/diseases` | Get all diseases |
| GET | `/api/disease/<name>` | Get specific disease info |

### Predict Request Body:
```json
{
  "image": "data:image/jpeg;base64,/9j/4AAQ..."
}
```

### Predict Response:
```json
{
  "success": true,
  "prediction": {
    "disease_name": "Tomato Late Blight",
    "confidence": 94.7,
    "is_healthy": false,
    "top3_predictions": [...]
  },
  "disease_info": {
    "symptoms": "...",
    "treatment": "...",
    "prevention": "...",
    "severity": "Very High"
  }
}
```

---

## 🚀 Deployment

### Backend (Railway.app - Free):
```bash
# Install Railway CLI
npm install -g @railway/cli
railway login
railway new

# Add Procfile
echo "web: gunicorn app:app" > Procfile

railway up
```

### Frontend (Netlify - Free):
```bash
cd frontend
npm run build

# Drag 'build' folder to netlify.com/drop
# OR install Netlify CLI:
npm install -g netlify-cli
netlify deploy --prod --dir=build
```

### Database (PlanetScale - Free):
1. Go to planetscale.com
2. Create database: `crop_disease_db`
3. Import SQL from `database/setup_database.sql`
4. Update backend environment variables

---

## 🤖 Model Architecture (CNN / LONS)

```
Input (224×224×3)
       ↓
MobileNetV2 (pre-trained ImageNet)
  - 154 layers frozen (Phase 1)
  - Last 30 layers fine-tuned (Phase 2)
       ↓
GlobalAveragePooling2D
       ↓
BatchNormalization
       ↓
Dense(512, ReLU) + Dropout(0.5)
       ↓
Dense(256, ReLU) + Dropout(0.3)
       ↓
Dense(38, Softmax)   ← 38 disease classes
```

**Why MobileNetV2 (LONS)?**
- Lightweight (small model size ~14MB base)
- Fast inference (<1 second on CPU)
- Pre-trained on ImageNet (1.4M images)
- Excellent for mobile/web deployment
- 2-phase training: freeze → fine-tune

---

## 📊 Model Performance Targets

| Metric | Target |
|--------|--------|
| Validation Accuracy | ≥ 85% |
| Prediction Speed | < 3 seconds |
| Model Size | ~50MB |
| Supported Diseases | 38 classes |

---

## 🌍 SDG Goals Addressed
- **SDG 2: Zero Hunger** - Early disease detection improves crop yield
- **SDG 9: Innovation** - AI in agriculture
- **SDG 12: Responsible Consumption** - Reduce crop waste
- **SDG 15: Life on Land** - Promote healthy agriculture

---

## 🛠 Tech Stack

| Layer | Technology |
|-------|------------|
| AI/ML | TensorFlow, MobileNetV2, Scikit-learn |
| Backend | Python, Flask, Gunicorn |
| Frontend | React 18, Tailwind CSS |
| Database | MySQL 8.0 |
| Camera | MediaDevices API |
| Deploy | Railway + Netlify + PlanetScale |

---

## ❓ Troubleshooting

**"Model not loaded"** → Train the model first (Step 3)

**"Cannot connect to server"** → Make sure Flask is running on port 5000

**"DB Connection error"** → Check MySQL credentials in database.py

**Camera not working** → Use HTTPS in production. Camera requires secure context.

**Low accuracy** → Ensure dataset is properly organized with 38 class folders

---

*Built with ❤️ for smart agriculture | CropGuard AI v1.0*
