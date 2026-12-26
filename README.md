# आरोग्यसाथी Pro (ArogyaSathi Pro) — Android & iOS Flutter Fitness App

Marathi (मराठी) आणि Hindi (हिंदी) भाषेतील संपूर्ण अचूक फिटनेस आणि हेल्थ ट्रॅकर Flutter प्रोजेक्ट.

## Included Pro Features
- **Steps & Accurate Stride Distance**: उंची आणि लिंगानुसार अचूक stride length (`0.415 * height` / `0.413 * height`) व वजनानुसार कॅलरी मोजणी.
- **Sleep Tracker**: झोपण्याची व उठण्याची वेळ (midnight crossover अचूक मोजणी), Deep/REM/Light टप्पे आणि गुणवत्ता नोंद.
- **Diet & Protein Tracker**: भारतीय आहार presets (पोहे, चपाती-भाजी, डाळ-भात, अंडी, पनीर, फळे), कस्टम जेवण आणि TDEE शिल्लक कॅलरी.
- **Workout Live Timer (MET Accurate)**: तुमच्या वजनानुसार अचूक MET कॅलरी मोजणी (`MET * weightKg * mins / 60`).
- **Heart Rate (BPM) & Water Tracker**: हृदयाचे ठोके आणि पाण्याचे ग्लास ट्रॅकिंग.
- **7-Day Progress Chart + BMI / BMR (Mifflin-St Jeor) / TDEE Calculator**.

## Build Android APK & iOS App
1. Extract `arogyasathi_pro_flutter_app.zip` into a folder.
2. Run inside the folder:
   ```bash
   flutter create --org com.arogyasathi --project-name arogyasathi_fitness .
   flutter pub get
   flutter run
   ```
3. Build release Android APK:
   ```bash
   flutter build apk --release
   ```
4. Build iOS (macOS + Xcode):
   ```bash
   cd ios && pod install && cd ..
   flutter build ipa
   ```
