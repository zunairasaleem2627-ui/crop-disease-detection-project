-- ══════════════════════════════════════════════════════════════════
-- CROP DISEASE DETECTION - Database Setup
-- Run this file in MySQL: mysql -u root -p < setup_database.sql
-- ══════════════════════════════════════════════════════════════════

CREATE DATABASE IF NOT EXISTS crop_disease_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE crop_disease_db;

-- Drop and recreate diseases table
DROP TABLE IF EXISTS diseases;
CREATE TABLE diseases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(200) UNIQUE NOT NULL COMMENT 'PlantVillage class name e.g. Tomato___Late_blight',
    name VARCHAR(200) NOT NULL COMMENT 'Human readable name',
    crop VARCHAR(100) NOT NULL,
    severity ENUM('None','Low','Medium','Medium-High','High','Very High') DEFAULT 'Medium',
    symptoms TEXT COMMENT 'Visible disease symptoms',
    causes TEXT COMMENT 'What causes the disease',
    treatment TEXT COMMENT 'Chemical treatment recommendations',
    prevention TEXT COMMENT 'Prevention methods',
    organic_treatment TEXT COMMENT 'Organic/natural remedies',
    image_url VARCHAR(500) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_crop (crop),
    INDEX idx_severity (severity)
) ENGINE=InnoDB;

-- ══════════════════════════════════════════════════════════════════
-- INSERT DISEASE DATA (38 PlantVillage Classes)
-- ══════════════════════════════════════════════════════════════════

INSERT INTO diseases (class_name, name, crop, severity, symptoms, causes, treatment, prevention, organic_treatment) VALUES

-- APPLE
('Apple___Apple_scab', 'Apple Scab', 'Apple', 'High',
 'Olive-green to black spots on leaves and fruit. Corky, scab-like lesions. Leaves drop early.',
 'Venturia inaequalis fungus. Spores overwinter in fallen leaves. Released in spring during wet weather.',
 'Apply captan, myclobutanil, or mancozeb fungicides at 7-14 day intervals during spring. Start at green tip stage.',
 'Rake and destroy fallen leaves. Plant resistant varieties. Apply preventive sprays in spring.',
 'Sulfur sprays every 7-10 days. Copper fungicide at bud break. Remove infected leaves.'),

('Apple___Black_rot', 'Apple Black Rot', 'Apple', 'High',
 'Purple spots on leaves enlarging to brown with purple borders. Fruit shows brown to black rot starting at calyx.',
 'Botryosphaeria obtusa fungus. Overwinters in mummified fruit and dead bark.',
 'Apply captan or thiophanate-methyl. Remove infected fruit and cankered wood.',
 'Remove mummified fruit. Prune out dead or cankered wood in winter.',
 'Copper sprays. Remove all infected plant material. Prune for good air circulation.'),

('Apple___Cedar_apple_rust', 'Cedar Apple Rust', 'Apple', 'Medium',
 'Bright orange-yellow spots on upper leaf surfaces. Pale orange-yellow spots on undersides.',
 'Gymnosporangium juniperi-virginianae. Requires both apple and cedar/juniper to complete lifecycle.',
 'Apply myclobutanil, triadimefon or mancozeb from pink bud through petal fall.',
 'Remove nearby cedar/juniper trees. Plant resistant apple varieties.',
 'Sulfur-based sprays. Neem oil. Remove galls from cedar trees in winter.'),

('Apple___healthy', 'Healthy Apple', 'Apple', 'None',
 'No disease symptoms. Leaves are green and vigorous. Fruit developing normally.',
 'N/A - Plant is healthy',
 'No treatment needed. Maintain regular care.',
 'Continue good orchard management. Regular pruning and fertilization.',
 'Continue organic maintenance practices.'),

-- BLUEBERRY
('Blueberry___healthy', 'Healthy Blueberry', 'Blueberry', 'None',
 'No disease symptoms. Plant appears healthy.',
 'N/A',
 'No treatment needed.',
 'Maintain proper soil pH (4.5-5.5). Regular fertilization.',
 'Continue organic care.'),

-- CHERRY
('Cherry_(including_sour)___Powdery_mildew', 'Cherry Powdery Mildew', 'Cherry', 'Medium',
 'White powdery coating on leaves, shoots, and fruit. Leaves curl and distort. Young shoots may die.',
 'Podosphaera clandestina fungus. Favored by warm days, cool nights and high humidity.',
 'Apply sulfur, myclobutanil, or trifloxystrobin fungicides.',
 'Plant resistant varieties. Prune for good air circulation. Avoid excessive nitrogen.',
 'Potassium bicarbonate solution. Neem oil. Milk spray (1:9 milk/water ratio).'),

('Cherry_(including_sour)___healthy', 'Healthy Cherry', 'Cherry', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Maintain proper care and pruning.',
 'Continue organic maintenance.'),

-- CORN
('Corn_(maize)___Cercospora_leaf_spot Gray_leaf_spot', 'Corn Gray Leaf Spot', 'Corn', 'Medium-High',
 'Rectangular tan to gray lesions with yellow halos running parallel to leaf veins.',
 'Cercospora zeae-maydis fungus. Favored by warm, humid weather. Spreads via airborne spores.',
 'Apply azoxystrobin, pyraclostrobin, or propiconazole. Apply at VT/R1 growth stage.',
 'Plant resistant hybrids. Crop rotation. Reduce crop residue.',
 'Copper-based fungicides.'),

('Corn_(maize)___Common_rust_', 'Corn Common Rust', 'Corn', 'Medium',
 'Small, circular to elongated golden-brown pustules on leaf surfaces. Pustules rupture to release powdery spores.',
 'Puccinia sorghi fungus. Wind-borne spores. Favored by cool temperatures (60-70°F) and humidity.',
 'Apply triazole or strobilurin fungicides if infection is severe.',
 'Plant resistant hybrids. Early planting. Monitor fields regularly.',
 'Sulfur-based fungicides for mild infections.'),

('Corn_(maize)___Northern_Leaf_Blight', 'Corn Northern Leaf Blight', 'Corn', 'Medium-High',
 'Large, cigar-shaped gray-green to tan lesions 1-6 inches long on leaves.',
 'Exserohilum turcicum fungus. Airborne spores. Favored by moderate temperature and high humidity.',
 'Apply propiconazole, azoxystrobin or pyraclostrobin at VT growth stage.',
 'Plant resistant hybrids. Crop rotation. Tillage to bury infected debris.',
 'Copper-based fungicides.'),

('Corn_(maize)___healthy', 'Healthy Corn', 'Corn', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Balanced nutrition. Proper spacing. Regular scouting.',
 'Continue organic maintenance.'),

-- GRAPE
('Grape___Black_rot', 'Grape Black Rot', 'Grape', 'High',
 'Circular tan spots with dark borders on leaves. Infected berries shrivel into black, wrinkled mummies.',
 'Guignardia bidwellii fungus. Overwinters in mummified berries and infected canes.',
 'Apply myclobutanil, mancozeb or captan from pre-bloom through fruit development.',
 'Remove all mummified berries during dormant season. Maintain open canopy. Good air circulation.',
 'Copper sulfate sprays. Sulfur-based fungicides during growing season.'),

('Grape___Esca_(Black_Measles)', 'Grape Esca (Black Measles)', 'Grape', 'High',
 'Tiger-stripe pattern on leaves: interveinal areas bleach yellow/red while veins stay green. Berries show purple-black spots.',
 'Complex of fungi including Phaeomoniella chlamydospora. Enters through pruning wounds.',
 'No effective chemical control available. Remove infected vines. Protect pruning wounds.',
 'Make pruning cuts during dry weather. Apply fungicide paste to large wounds.',
 'Essential oil-based wound sealants.'),

('Grape___Leaf_blight_(Isariopsis_Leaf_Spot)', 'Grape Leaf Blight', 'Grape', 'Medium',
 'Brown to black irregular spots on leaves. Spots may have yellow halos. Severe infections cause leaf drop.',
 'Pseudocercospora vitis fungus. Favored by warm, humid conditions.',
 'Apply copper-based fungicides or mancozeb.',
 'Improve air circulation through pruning. Avoid overhead irrigation.',
 'Copper hydroxide sprays.'),

('Grape___healthy', 'Healthy Grape', 'Grape', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Proper trellising. Regular pruning. Good soil management.',
 'Continue organic vineyard care.'),

-- ORANGE
('Orange___Haunglongbing_(Citrus_greening)', 'Citrus Greening (HLB)', 'Orange', 'Very High',
 'Yellow shoots, blotchy mottling of leaves, lopsided bitter fruit that remains green at base. Trees gradually decline.',
 'Candidatus Liberibacter asiaticus bacteria. Spread by Asian citrus psyllid insect.',
 'No cure available. Manage psyllid with insecticides. Remove infected trees to prevent spread.',
 'Use certified disease-free nursery stock. Control psyllid populations. Scout regularly.',
 'Neem oil to control psyllid. Nutritional sprays to manage symptoms.'),

-- PEACH
('Peach___Bacterial_spot', 'Peach Bacterial Spot', 'Peach', 'Medium-High',
 'Small, water-soaked spots on leaves that turn purple-brown. Spots may drop out leaving shot-holes. Fruit shows scab-like lesions.',
 'Xanthomonas arboricola pv. pruni bacteria. Spread by rain splash and wind.',
 'Apply copper-based bactericides. Apply during dormant and growing season.',
 'Plant resistant varieties. Avoid overhead irrigation. Prune for good air circulation.',
 'Copper hydroxide. Copper sulfate sprays.'),

('Peach___healthy', 'Healthy Peach', 'Peach', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Regular pruning. Proper fertilization. Pest monitoring.',
 'Continue organic care.'),

-- PEPPER
('Pepper,_bell___Bacterial_spot', 'Pepper Bacterial Spot', 'Pepper', 'High',
 'Small, water-soaked lesions on leaves turning brown-black. Raised, scab-like spots on fruit. Defoliation in severe cases.',
 'Xanthomonas euvesicatoria bacteria. Spread by rain, irrigation, tools. Favored by warm, wet weather.',
 'Apply copper-based bactericides. Fixed copper compounds are most effective.',
 'Use disease-free certified seed. Avoid overhead irrigation. 2-3 year crop rotation.',
 'Copper hydroxide sprays. Remove infected plant debris.'),

('Pepper,_bell___healthy', 'Healthy Bell Pepper', 'Pepper', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Proper irrigation. Balanced fertilization. Good air circulation.',
 'Continue organic maintenance.'),

-- POTATO
('Potato___Early_blight', 'Potato Early Blight', 'Potato', 'Medium',
 'Dark brown, circular to angular target-like spots on older leaves. Yellowing around spots. Leaf drop.',
 'Alternaria solani fungus. Favored by warm days and cool nights. Spreads in wet conditions.',
 'Apply chlorothalonil, mancozeb, or azoxystrobin. Begin applications when disease first appears.',
 'Plant certified seed. Rotate crops. Destroy infected debris. Avoid excessive nitrogen.',
 'Neem oil spray. Copper-based fungicides.'),

('Potato___Late_blight', 'Potato Late Blight', 'Potato', 'Very High',
 'Water-soaked, pale green spots on leaves turning brown/black. White cottony growth on leaf undersides. Tuber shows brown, granular rot.',
 'Phytophthora infestans oomycete. Spreads rapidly in cool (50-70°F) wet weather. Can destroy entire fields.',
 'Apply mefenoxam, cymoxanil, or copper fungicides preventively. Apply before symptoms appear.',
 'Use certified seed. Hill soil around plants. Destroy infected tubers. Improve drainage.',
 'Copper hydroxide. Remove and destroy infected plants immediately.'),

('Potato___healthy', 'Healthy Potato', 'Potato', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Use certified seed. Proper hilling. Balanced fertilization.',
 'Continue organic production practices.'),

-- RASPBERRY
('Raspberry___healthy', 'Healthy Raspberry', 'Raspberry', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Proper pruning. Good drainage. Regular scouting.',
 'Continue organic care.'),

-- SOYBEAN
('Soybean___healthy', 'Healthy Soybean', 'Soybean', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Crop rotation. Proper plant spacing. Balanced nutrition.',
 'Continue organic management.'),

-- SQUASH
('Squash___Powdery_mildew', 'Squash Powdery Mildew', 'Squash', 'Medium',
 'White powdery coating on leaf surfaces, stems, and vines. Leaves turn yellow and die prematurely.',
 'Podosphaera xanthii or Erysiphe cichoracearum fungi. Spreads in warm, dry weather with high humidity.',
 'Apply potassium bicarbonate, sulfur, or myclobutanil fungicides.',
 'Plant resistant varieties. Ensure good air circulation. Avoid overhead watering.',
 'Baking soda spray (1 tbsp/gallon water). Neem oil. Milk spray.'),

-- STRAWBERRY
('Strawberry___Leaf_scorch', 'Strawberry Leaf Scorch', 'Strawberry', 'Medium',
 'Small purplish-red spots on leaves enlarging to irregular brown blotches. Severely infected leaves look scorched.',
 'Diplocarpon earlianum fungus. Spreads in warm, wet conditions via spores.',
 'Apply captan or thiram fungicides. Remove infected leaves.',
 'Plant resistant varieties. Remove old foliage after harvest. Good air circulation.',
 'Copper-based fungicides. Remove infected plant material.'),

('Strawberry___healthy', 'Healthy Strawberry', 'Strawberry', 'None',
 'No disease symptoms.',
 'N/A',
 'No treatment needed.',
 'Proper planting distance. Regular renovation. Weed control.',
 'Continue organic management.'),

-- TOMATO
('Tomato___Bacterial_spot', 'Tomato Bacterial Spot', 'Tomato', 'High',
 'Small, water-soaked circular spots on leaves turning brown with yellow halo. Raised, scab-like spots on fruit.',
 'Xanthomonas vesicatoria bacteria. Spread by rain, wind, insects. Enters through wounds.',
 'Apply copper-based bactericides. Mix copper with mancozeb for better control.',
 'Use disease-free seeds and transplants. Avoid overhead irrigation. Crop rotation.',
 'Copper hydroxide spray. Remove infected plant material.'),

('Tomato___Early_blight', 'Tomato Early Blight', 'Tomato', 'Medium',
 'Dark brown spots with concentric rings (target/bullseye pattern) on lower leaves first. Yellow halo around spots.',
 'Alternaria solani fungus. Spreads via water splash and wind. Favored by warm humid conditions.',
 'Apply chlorothalonil, mancozeb, or azoxystrobin at first sign. Repeat every 7-14 days.',
 'Mulch to prevent spore splash. Remove affected leaves. Stake plants.',
 'Neem oil spray. Copper fungicide. Baking soda solution.'),

('Tomato___Late_blight', 'Tomato Late Blight', 'Tomato', 'Very High',
 'Irregular, greasy-looking dark brown/black lesions on leaves. White fuzzy mold on leaf undersides. Fruit has dark, firm rot.',
 'Phytophthora infestans oomycete. Spreads explosively in cool, wet weather (60-70°F).',
 'Apply copper, chlorothalonil, mancozeb, or mefenoxam preventively. Apply before symptoms appear.',
 'Use resistant varieties. Avoid overhead watering. Remove infected plants immediately.',
 'Copper sulfate. Baking soda solution. Remove infected plants.'),

('Tomato___Leaf_Mold', 'Tomato Leaf Mold', 'Tomato', 'Medium',
 'Pale green/yellow spots on upper leaf surface. Olive-green to brown velvet mold on undersides.',
 'Passalora fulva fungus. Favored by high humidity (>85%) and moderate temperatures.',
 'Apply chlorothalonil, mancozeb, or copper fungicides.',
 'Reduce humidity in greenhouses. Increase air circulation. Avoid overhead watering.',
 'Copper-based fungicides. Improve ventilation.'),

('Tomato___Septoria_leaf_spot', 'Tomato Septoria Leaf Spot', 'Tomato', 'Medium',
 'Small circular spots with dark borders and lighter gray centers on lower leaves. Tiny black specks visible in centers.',
 'Septoria lycopersici fungus. Spreads by water splash from soil. Favored by warm, wet weather.',
 'Apply chlorothalonil, mancozeb, or copper fungicides. Remove infected lower leaves.',
 'Mulch to prevent spore splash. Stake plants. Avoid overhead irrigation. Crop rotation.',
 'Copper fungicides. Remove and destroy infected leaves.'),

('Tomato___Spider_mites Two-spotted_spider_mite', 'Tomato Spider Mites', 'Tomato', 'Medium-High',
 'Fine stippling and yellowing on leaves. Fine webbing on undersides of leaves. Bronze or rusty appearance.',
 'Tetranychus urticae mite infestation. Favored by hot, dry conditions. Reproduces rapidly.',
 'Apply abamectin, bifenazate, or spiromesifen miticides. Rotate chemicals to prevent resistance.',
 'Monitor regularly. Control with water sprays. Avoid drought stress.',
 'Neem oil spray. Insecticidal soap. Predatory mites (biological control).'),

('Tomato___Target_Spot', 'Tomato Target Spot', 'Tomato', 'Medium',
 'Brown spots with concentric rings and yellow halo. Affects leaves, stems and fruit. Causes defoliation.',
 'Corynespora cassiicola fungus. Favored by high humidity and temperatures of 25-30°C.',
 'Apply azoxystrobin, trifloxystrobin, or chlorothalonil fungicides.',
 'Prune lower leaves. Improve air circulation. Avoid leaf wetness.',
 'Copper-based fungicides. Remove infected plant material.'),

('Tomato___Tomato_Yellow_Leaf_Curl_Virus', 'Tomato Yellow Leaf Curl Virus', 'Tomato', 'High',
 'Upward curling of leaf margins. Yellow leaf edges. Stunted plant growth. Reduced fruit set.',
 'Tomato yellow leaf curl virus (TYLCV). Transmitted by whitefly (Bemisia tabaci).',
 'No cure. Control whitefly with imidacloprid or thiamethoxam insecticides.',
 'Use resistant varieties. Control whitefly with reflective mulch. Yellow sticky traps.',
 'Neem oil to control whitefly. Remove infected plants. Insecticidal soap.'),

('Tomato___Tomato_mosaic_virus', 'Tomato Mosaic Virus', 'Tomato', 'High',
 'Mosaic pattern of light and dark green on leaves. Leaves may be distorted or twisted. Fruit shows color irregularities.',
 'Tomato mosaic virus (ToMV). Spread by mechanical contact, tools, hands, seeds.',
 'No cure. Remove infected plants. Disinfect tools with bleach solution.',
 'Use resistant varieties and certified seed. Disinfect tools between plants. Control aphids.',
 'Remove infected plants immediately. Wash hands before working with plants.'),

('Tomato___healthy', 'Healthy Tomato', 'Tomato', 'None',
 'No disease symptoms. Plant appears vigorous and healthy.',
 'N/A',
 'No treatment needed. Continue regular care.',
 'Regular pruning, proper watering, and balanced fertilization.',
 'Continue organic maintenance practices.');

-- Verify insertion
SELECT COUNT(*) as total_diseases FROM diseases;
SELECT crop, COUNT(*) as count FROM diseases GROUP BY crop ORDER BY count DESC;
