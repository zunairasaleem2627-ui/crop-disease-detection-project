"""
CROP DISEASE DETECTION - Database Module
MySQL database connection with disease info
"""

import os
import mysql.connector
from mysql.connector import Error

# ─── DATABASE CONFIG ──────────────────────────────────────────────────────────
DB_CONFIG = {
    'host': os.environ.get('DB_HOST', 'localhost'),
    'database': os.environ.get('DB_NAME', 'crop_disease_db'),
    'user': os.environ.get('DB_USER', 'root'),
    'password': os.environ.get('DB_PASSWORD', 'your_password'),
    'port': int(os.environ.get('DB_PORT', 3306))
}

# ─── FALLBACK DATA (when DB not connected) ───────────────────────────────────
DISEASE_DATA = {
    "Tomato___Late_blight": {
        "name": "Tomato Late Blight",
        "crop": "Tomato",
        "severity": "High",
        "symptoms": "Dark brown or black lesions on leaves and stems. White mold visible on undersides of leaves in humid conditions. Fruit shows firm, brown patches.",
        "causes": "Caused by Phytophthora infestans fungus-like organism. Spreads rapidly in cool, wet weather (60-70°F). Airborne spores.",
        "treatment": "Apply copper-based fungicides or mancozeb. Remove infected plant parts immediately. Improve air circulation. Avoid overhead watering.",
        "prevention": "Use resistant varieties. Rotate crops. Destroy infected plant debris. Apply preventive fungicides before symptoms appear.",
        "organic_treatment": "Spray diluted baking soda solution (1 tbsp per gallon). Use neem oil. Apply copper sulfate spray."
    },
    "Tomato___Early_blight": {
        "name": "Tomato Early Blight",
        "crop": "Tomato",
        "severity": "Medium",
        "symptoms": "Dark brown spots with concentric rings (target-like pattern). Yellowing around spots. Lower leaves affected first.",
        "causes": "Alternaria solani fungus. Spreads via water splash, wind, infected tools. Favored by warm, humid conditions.",
        "treatment": "Apply chlorothalonil or mancozeb fungicide. Remove affected leaves. Water at base of plant.",
        "prevention": "Mulch around plants. Stake plants for air circulation. Avoid wetting foliage. Use certified disease-free seeds.",
        "organic_treatment": "Neem oil spray. Copper fungicide. Remove and destroy infected leaves."
    },
    "Corn_(maize)___Northern_Leaf_Blight": {
        "name": "Corn Northern Leaf Blight",
        "crop": "Corn",
        "severity": "Medium-High",
        "symptoms": "Long, cigar-shaped gray-green lesions on leaves. Lesions turn tan/brown as they age. Severe cases cause complete leaf death.",
        "causes": "Exserohilum turcicum fungus. Favored by moderate temperatures and high humidity. Spreads through airborne spores.",
        "treatment": "Apply propiconazole or azoxystrobin fungicides. Plant resistant hybrids.",
        "prevention": "Use resistant varieties. Crop rotation. Tillage to bury infected debris.",
        "organic_treatment": "Copper-based fungicides. Improve field drainage."
    },
    "Apple___Apple_scab": {
        "name": "Apple Scab",
        "crop": "Apple",
        "severity": "High",
        "symptoms": "Olive-green to black spots on leaves. Corky, scab-like lesions on fruit. Leaves may drop early.",
        "causes": "Venturia inaequalis fungus. Primary infection from overwintered spores in fallen leaves.",
        "treatment": "Apply captan or mancozeb fungicides. Remove fallen leaves.",
        "prevention": "Rake and destroy fallen leaves. Plant resistant varieties. Apply preventive sprays in spring.",
        "organic_treatment": "Sulfur sprays. Copper fungicide. Remove infected leaves."
    },
    "Potato___Late_blight": {
        "name": "Potato Late Blight",
        "crop": "Potato",
        "severity": "Very High",
        "symptoms": "Water-soaked spots on leaves that turn brown and black. White fungal growth on leaf undersides. Tubers show brown, granular rot.",
        "causes": "Phytophthora infestans. Same pathogen as tomato late blight. Cool, wet conditions.",
        "treatment": "Apply mefenoxam or copper-based fungicides. Hill up soil around plants. Destroy infected tubers.",
        "prevention": "Use certified seed potatoes. Improve drainage. Monitor fields regularly.",
        "organic_treatment": "Copper hydroxide. Remove infected plants immediately."
    },
    "Grape___Black_rot": {
        "name": "Grape Black Rot",
        "crop": "Grape",
        "severity": "High",
        "symptoms": "Circular tan spots with dark borders on leaves. Infected berries shrivel into black, mummified fruit.",
        "causes": "Guignardia bidwellii fungus. Overwinters in mummified berries and infected canes.",
        "treatment": "Apply myclobutanil or mancozeb. Remove mummified fruit. Prune infected canes.",
        "prevention": "Remove all mummified berries during dormant season. Maintain open canopy.",
        "organic_treatment": "Copper sulfate. Sulfur-based sprays during growing season."
    },
    "Wheat___Leaf_rust": {
        "name": "Wheat Leaf Rust",
        "crop": "Wheat",
        "severity": "Medium-High",
        "symptoms": "Orange-red pustules on upper leaf surfaces. Pustules turn black as season progresses. Severe infection reduces grain quality.",
        "causes": "Puccinia triticina fungus. Wind-borne spores. Favored by mild temperatures and wet conditions.",
        "treatment": "Apply triazole fungicides (propiconazole, tebuconazole). Apply at first sign of disease.",
        "prevention": "Plant resistant varieties. Apply preventive fungicides. Monitor fields closely.",
        "organic_treatment": "Sulfur-based fungicides. Cultural practices to reduce humidity."
    },
    "Rice___Leaf_blast": {
        "name": "Rice Leaf Blast",
        "crop": "Rice",
        "severity": "High",
        "symptoms": "Diamond-shaped lesions with gray centers and brown borders. Severe infections can kill entire shoots.",
        "causes": "Magnaporthe oryzae fungus. Favored by high humidity, cool nights, and excess nitrogen.",
        "treatment": "Apply tricyclazole or isoprothiolane fungicides. Reduce nitrogen fertilization.",
        "prevention": "Plant resistant varieties. Avoid excess nitrogen. Maintain proper water management.",
        "organic_treatment": "Silicon fertilizers increase resistance. Remove infected plant tissue."
    },
    "healthy": {
        "name": "Healthy Plant",
        "crop": "Various",
        "severity": "None",
        "symptoms": "No disease symptoms detected. Plant appears healthy.",
        "causes": "N/A - Plant is healthy",
        "treatment": "No treatment required. Continue good agricultural practices.",
        "prevention": "Maintain proper irrigation, fertilization and pest monitoring.",
        "organic_treatment": "Continue regular organic care practices."
    }
}

# ─── DATABASE CONNECTION ──────────────────────────────────────────────────────
def get_connection():
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        return conn
    except Error as e:
        print(f"⚠️ DB Connection error: {e}")
        return None

def get_disease_info(disease_class: str) -> dict:
    """Get disease info - first tries DB, then falls back to local data"""
    conn = get_connection()
    if conn:
        try:
            cursor = conn.cursor(dictionary=True)
            cursor.execute(
                "SELECT * FROM diseases WHERE class_name = %s OR class_name LIKE %s",
                (disease_class, f"%{disease_class.split('___')[-1]}%")
            )
            result = cursor.fetchone()
            cursor.close()
            conn.close()
            if result:
                return result
        except Error as e:
            print(f"DB query error: {e}")

    # Fallback to local data
    for key, data in DISEASE_DATA.items():
        if key.lower() in disease_class.lower() or disease_class.lower() in key.lower():
            return data

    # Generic response
    if 'healthy' in disease_class.lower():
        return DISEASE_DATA['healthy']
    
    return {
        "name": disease_class.replace('___', ' - ').replace('_', ' ').title(),
        "crop": disease_class.split('___')[0].replace('_', ' ').title() if '___' in disease_class else "Unknown",
        "severity": "Unknown",
        "symptoms": "Please consult an agricultural expert for detailed symptom information.",
        "causes": "Fungal, bacterial, or viral pathogen. Environmental conditions play a role.",
        "treatment": "Apply appropriate fungicide or bactericide. Consult local agricultural extension office.",
        "prevention": "Use disease-resistant varieties. Practice crop rotation. Maintain field hygiene.",
        "organic_treatment": "Neem oil spray. Copper-based fungicides. Remove and destroy infected plant material."
    }

def get_all_diseases() -> list:
    """Get all diseases from database or fallback data"""
    conn = get_connection()
    if conn:
        try:
            cursor = conn.cursor(dictionary=True)
            cursor.execute("SELECT * FROM diseases ORDER BY crop_name, disease_name")
            results = cursor.fetchall()
            cursor.close()
            conn.close()
            if results:
                return results
        except Error as e:
            print(f"DB query error: {e}")

    return list(DISEASE_DATA.values())


# ─── DATABASE SETUP SQL ───────────────────────────────────────────────────────
SETUP_SQL = """
CREATE DATABASE IF NOT EXISTS crop_disease_db;
USE crop_disease_db;

CREATE TABLE IF NOT EXISTS diseases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(200) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    crop VARCHAR(100) NOT NULL,
    severity ENUM('None','Low','Medium','Medium-High','High','Very High') DEFAULT 'Medium',
    symptoms TEXT,
    causes TEXT,
    treatment TEXT,
    prevention TEXT,
    organic_treatment TEXT,
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert disease data
INSERT IGNORE INTO diseases (class_name, name, crop, severity, symptoms, causes, treatment, prevention, organic_treatment)
VALUES
('Tomato___Late_blight', 'Tomato Late Blight', 'Tomato', 'High',
 'Dark brown or black lesions on leaves and stems. White mold in humid conditions.',
 'Phytophthora infestans fungus-like organism. Spreads in cool wet weather.',
 'Apply copper-based fungicides. Remove infected parts. Improve air circulation.',
 'Use resistant varieties. Rotate crops. Destroy infected debris.',
 'Baking soda solution. Neem oil spray.'),

('Tomato___Early_blight', 'Tomato Early Blight', 'Tomato', 'Medium',
 'Dark brown target-like spots. Yellowing around spots. Lower leaves first.',
 'Alternaria solani fungus. Favored by warm humid conditions.',
 'Apply chlorothalonil fungicide. Remove affected leaves.',
 'Mulch around plants. Avoid wetting foliage.',
 'Neem oil spray. Copper fungicide.'),

('Potato___Late_blight', 'Potato Late Blight', 'Potato', 'Very High',
 'Water-soaked spots turning brown/black. White growth on leaf undersides.',
 'Phytophthora infestans. Cool wet conditions.',
 'Apply mefenoxam fungicide. Destroy infected tubers.',
 'Use certified seed potatoes. Improve drainage.',
 'Copper hydroxide. Remove infected plants.'),

('Corn_(maize)___Northern_Leaf_Blight', 'Northern Leaf Blight', 'Corn', 'Medium-High',
 'Long cigar-shaped gray-green lesions. Turn tan/brown as they age.',
 'Exserohilum turcicum fungus. High humidity.',
 'Apply propiconazole fungicide. Plant resistant hybrids.',
 'Crop rotation. Tillage to bury debris.',
 'Copper-based fungicides.'),

('Apple___Apple_scab', 'Apple Scab', 'Apple', 'High',
 'Olive-green to black spots on leaves. Corky lesions on fruit.',
 'Venturia inaequalis fungus from overwintered spores.',
 'Apply captan or mancozeb fungicides.',
 'Rake fallen leaves. Plant resistant varieties.',
 'Sulfur sprays. Copper fungicide.'),

('Grape___Black_rot', 'Grape Black Rot', 'Grape', 'High',
 'Tan spots on leaves. Berries shrivel into black mummified fruit.',
 'Guignardia bidwellii fungus. Overwinters in mummified berries.',
 'Apply myclobutanil. Remove mummified fruit.',
 'Remove mummies during dormancy. Open canopy.',
 'Copper sulfate. Sulfur sprays.'),

('Rice___Leaf_blast', 'Rice Leaf Blast', 'Rice', 'High',
 'Diamond-shaped lesions with gray centers and brown borders.',
 'Magnaporthe oryzae. High humidity, excess nitrogen.',
 'Apply tricyclazole fungicide. Reduce nitrogen.',
 'Plant resistant varieties. Proper water management.',
 'Silicon fertilizers. Remove infected tissue.');
"""

if __name__ == '__main__':
    print("Database setup SQL:")
    print(SETUP_SQL)
