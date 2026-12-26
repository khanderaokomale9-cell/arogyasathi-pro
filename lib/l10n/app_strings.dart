class AppStrings {
  final String lang;
  const AppStrings(this.lang);

  bool get isHi => lang == 'hi';

  String get appTitle => 'आरोग्यसाथी Pro';
  String get appSubtitle => isHi ? 'संपूर्ण फिटनेस और सेहत ट्रैकर' : 'संपूर्ण फिटनेस व आरोग्य ट्रॅकर';
  String get greeting => isHi ? 'नमस्ते! क्या आप तैयार हैं?' : 'नमस्कार! तयार आहात का?';
  String get todayTitle => isHi ? 'आज की प्रगति' : 'आजची प्रगती';
  String streak(int d) => isHi ? '$d दिन की स्ट्रीक' : '$d दिवस स्ट्रीक';

  String get calories => isHi ? 'कैलोरी बर्न' : 'कॅलरी बर्न';
  String get activeMin => isHi ? 'सक्रिय समय' : 'सक्रिय वेळ';
  String get distance => isHi ? 'सटीक दूरी' : 'अचूक अंतर';
  String get minUnit => isHi ? 'मिनट' : 'मिनिटे';
  String get liveWalkStart => isHi ? 'चलना शुरू करें' : 'चालणे सुरू करा';
  String get liveWalkStop => isHi ? 'चलना रोकें' : 'चालणे थांबवा';

  String get sleepTitle => isHi ? 'नींद ट्रैकर (Sleep)' : 'झोप ट्रॅकर (Sleep)';
  String sleepGoal(double h) => isHi ? 'लक्ष्य: ${h.toStringAsFixed(1)} घंटे' : 'लक्ष्य: ${h.toStringAsFixed(1)} तास';
  String get bedTime => isHi ? 'सोने का समय' : 'झोपण्याची वेळ';
  String get wakeTime => isHi ? 'उठने का समय' : 'उठण्याची वेळ';
  String sleepDeep(String t) => isHi ? 'गहरी: $t' : 'गाढ: $t';
  String sleepRem(String t) => 'REM: $t';
  String sleepLight(String t) => isHi ? 'हल्की: $t' : 'हलकी: $t';

  String get waterTitle => isHi ? 'पानी ट्रैकर' : 'पाणी ट्रॅकर';
  String get addWater => isHi ? '+1 गिलास पानी (250 ml)' : '+1 ग्लास पाणी (250 ml)';
  String get heartRate => isHi ? 'हार्ट रेट' : 'हृदयाचे ठोके';
  String get hrNormal => isHi ? 'सामान्य' : 'सामान्य';
  String get hrLow => isHi ? 'कम' : 'कमी';
  String get hrHigh => isHi ? 'अधिक' : 'जास्त';
  String get intakeCard => isHi ? 'डाइट कैलोरी' : 'आहार कॅलरी';
  String get quickLogMeal => isHi ? '+ भोजन जोड़ें' : '+ जेवण जोडा';

  String get workoutHeader => isHi ? 'वर्कआउट और सटीक टाइमर' : 'व्यायाम व अचूक टायमर';
  String get workoutSub => isHi ? 'आपके वजन के अनुसार सटीक MET कैलोरी गणना' : 'तुमच्या वजनानुसार अचूक MET कॅलरी मोजणी';
  String get timerBadge => isHi ? 'लाइव टाइमर' : 'लाइव्ह टायमर';
  String timerCalEst(int c) => isHi ? 'सटीक कैलोरी: $c kcal' : 'अचूक कॅलरी: $c kcal';
  String get timerStart => isHi ? 'शुरू करें' : 'सुरू करा';
  String get timerPause => isHi ? 'रोकें' : 'थांबवा';
  String get timerSave => isHi ? 'सेव करें' : 'जतन करा';
  String get quickLogTitle => isHi ? 'त्वरित वर्कआउट जोड़ें' : 'त्वरित व्यायाम नोंदवा';
  String get workoutType => isHi ? 'प्रकार' : 'प्रकार';
  String get workoutMins => isHi ? 'समय (मिनट)' : 'वेळ (मिनिटे)';
  String get addWorkoutBtn => isHi ? 'वर्कआउट जोड़ें' : 'व्यायाम जोडा';
  String get todayWorkouts => isHi ? 'आज के वर्कआउट' : 'आजचे व्यायाम';
  String get noWorkouts => isHi ? 'आज अभी तक कोई वर्कआउट दर्ज नहीं किया गया है।' : 'आज अजून कोणताही व्यायाम नोंदवलेला नाही.';

  String get dietHeader => isHi ? 'डाइट और कैलोरी ट्रैकर' : 'आहार व कॅलरी ट्रॅकर';
  String get dietSub => isHi ? 'भारतीय भोजन, कैलोरी और प्रोटीन ट्रैकिंग' : 'भारतीय आहार, कॅलरी व प्रोटीन मोजणी';
  String get calGoalDiet => isHi ? 'दैनिक ज़रूरत (TDEE)' : 'दैनिक गरज (TDEE)';
  String get calRemaining => isHi ? 'बाकी कैलोरी' : 'शिल्लक कॅलरी';
  String get dietConsumed => isHi ? 'खाया गया' : 'खाल्लेले';
  String get dietBurned => isHi ? 'बर्न' : 'बर्न';
  String get dietProtein => isHi ? 'प्रोटीन' : 'प्रोटीन';
  String get quickMealsTitle => isHi ? 'त्वरित भोजन जोड़ें' : 'त्वरित जेवण जोडा';
  String get customMealTitle => isHi ? 'अन्य भोजन दर्ज करें' : 'इतर पदार्थ नोंदवा';
  String get mealName => isHi ? 'भोजन का नाम' : 'पदार्थाचे नाव';
  String get mealCal => isHi ? 'कैलोरी (kcal)' : 'कॅलरी (kcal)';
  String get mealProt => isHi ? 'प्रोटीन (g)' : 'प्रोटीन (g)';
  String get addMealBtn => isHi ? 'भोजन जोड़ें' : 'आहार जोडा';
  String get todayMeals => isHi ? 'आज का भोजन' : 'आजचा आहार';
  String get noMeals => isHi ? 'आज अभी तक कोई भोजन दर्ज नहीं किया गया है।' : 'आज अजून कोणताही आहार नोंदवलेला नाही.';

  String get progressHeader => isHi ? 'साप्ताहिक प्रगति' : 'साप्ताहिक प्रगती';
  String get progressSub => isHi ? '7 दिनों की रिपोर्ट, BMI और सटीक BMR/TDEE' : '7 दिवसांचा अहवाल, BMI आणि अचूक BMR/TDEE';
  String get chartTitle => isHi ? '7 दिनों का ग्राफ' : '7 दिवसांचा आलेख';
  String get chartSteps => isHi ? 'कदम' : 'पावले';
  String get chartSleep => isHi ? 'नींद' : 'झोप';
  String get chartWater => isHi ? 'पानी' : 'पाणी';
  String get chartCal => isHi ? 'कैलोरी' : 'कॅलरी';
  String get avgLabel => isHi ? 'औसत' : 'सरासरी';
  String get bestLabel => isHi ? 'सर्वश्रेष्ठ' : 'सर्वोत्तम';
  String get todayLabel => isHi ? 'आज' : 'आज';
  List<String> get days => isHi
      ? const ['सोम', 'मंगल', 'बुध', 'गुरु', 'शुक्र', 'शनि', 'आज']
      : const ['सोम', 'मंगळ', 'बुध', 'गुरु', 'शुक्र', 'शनि', 'आज'];

  String get bmiTitle => isHi ? 'सटीक BMI और BMR कैलकुलेटर' : 'अचूक BMI व BMR कॅल्क्युलेटर';
  String get heightCm => isHi ? 'ऊंचाई (cm)' : 'उंची (cm)';
  String get weightKg => isHi ? 'वजन (kg)' : 'वजन (kg)';
  String get ageYrs => isHi ? 'उम्र (वर्ष)' : 'वय (वर्षे)';
  String get gender => isHi ? 'लिंग' : 'लिंग';
  String get genderMale => isHi ? 'पुरुष (Male)' : 'पुरुष (Male)';
  String get genderFemale => isHi ? 'महिला (Female)' : 'स्त्री (Female)';
  String get yourBmi => isHi ? 'आपका BMI स्कोर' : 'तुमचा BMI स्कोर';
  String get updateBmi => isHi ? 'अपडेट' : 'अपडेट';
  String get bmiUnder => isHi ? 'कम वजन' : 'कमी वजन';
  String get bmiNormal => isHi ? 'सामान्य (बेहतरीन)' : 'सामान्य (उत्तम)';
  String get bmiOver => isHi ? 'अधिक वजन' : 'जास्त वजन';
  String get bmiObese => isHi ? 'मोटापा' : 'लठ्ठपणा';

  String get goalsHeader => isHi ? 'लक्ष्य और सेटिंग्स' : 'लक्ष्य आणि सेटिंग्ज';
  String get goalsSub => isHi ? 'अपने दैनिक लक्ष्य और भाषा चुनें' : 'तुमची दैनिक लक्ष्ये आणि भाषा निवडा';
  String get langSection => isHi ? 'ऐप की भाषा' : 'ॲपची भाषा';
  String get dailyGoalsTitle => isHi ? 'दैनिक लक्ष्य' : 'दैनिक लक्ष्ये';
  String get goalSteps => isHi ? 'कदम लक्ष्य' : 'पावले लक्ष्य';
  String get goalSleep => isHi ? 'नींद (घंटे)' : 'झोप (तास)';
  String get goalWater => isHi ? 'पानी (गिलास)' : 'पाणी (ग्लास)';
  String get goalCal => isHi ? 'कैलोरी बर्न (kcal)' : 'कॅलरी बर्न (kcal)';
  String get saveGoalsBtn => isHi ? 'लक्ष्य सेव करें' : 'लक्ष्य जतन करा';
  String get remindersTitle => isHi ? 'रिमाइंडर्स' : 'रिमाइंडर्स';
  String get remWater => isHi ? 'पानी पीने की याद (हर 2 घंटे में)' : 'पाणी पिण्याची आठवण (दर 2 तासांनी)';
  String get remWorkout => isHi ? 'सुबह का वर्कआउट रिमाइंडर (7:00 AM)' : 'सकाळचा व्यायाम रिमाइंडर (7:00 AM)';
  String get remSleep => isHi ? 'सोने की याद (10:30 PM)' : 'झोपेची आठवण (10:30 PM)';
  String get resetDataBtn => isHi ? 'आज का डेटा रीसेट करें' : 'आजचा डेटा रीसेट करा';

  String get navHome => isHi ? 'होम' : 'मुख्य';
  String get navWorkout => isHi ? 'वर्कआउट' : 'व्यायाम';
  String get navDiet => isHi ? 'डाइट' : 'आहार';
  String get navProgress => isHi ? 'प्रगति' : 'प्रगती';
  String get navGoals => isHi ? 'लक्ष्य' : 'लक्ष्य';

  String get modalResetTitle => isHi ? 'आज का डेटा रीसेट करें?' : 'आजचा डेटा रीसेट करायचा?';
  String get modalResetDesc => isHi
      ? 'आज के कदम, पानी, डाइट और वर्कआउट रिकॉर्ड शून्य हो जाएंगे।'
      : 'आजची पावले, पाणी, आहार व व्यायाम नोंदी शून्य होतील.';
  String get cancel => isHi ? 'रद्द करें' : 'रद्द करा';
  String get confirmReset => isHi ? 'रीसेट करें' : 'रीसेट करा';
  String get savedToast => isHi ? 'सफलतापूर्वक सेव किया गया!' : 'यशस्वीरित्या जतन झाले!';
}
