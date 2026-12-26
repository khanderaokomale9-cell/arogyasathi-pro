class WorkoutType {
  final String id;
  final double met;
  final String mr;
  final String hi;

  const WorkoutType({
    required this.id,
    required this.met,
    required this.mr,
    required this.hi,
  });

  String label(String lang) => lang == 'hi' ? hi : mr;
}

const List<WorkoutType> kWorkoutTypes = [
  WorkoutType(id: 'walk', met: 3.5, mr: 'चालणे (Brisk Walk)', hi: 'तेज़ चलना (Walk)'),
  WorkoutType(id: 'run', met: 9.8, mr: 'धावणे (Running)', hi: 'दौड़ना (Running)'),
  WorkoutType(id: 'yoga', met: 3.0, mr: 'योगा (Yoga)', hi: 'योगा (Yoga)'),
  WorkoutType(id: 'surya', met: 6.0, mr: 'सूर्य नमस्कार', hi: 'सूर्य नमस्कार'),
  WorkoutType(id: 'strength', met: 6.0, mr: 'पुश-अप्स / जिम', hi: 'पुश-अप्स / जिम'),
  WorkoutType(id: 'cycle', met: 7.5, mr: 'सायकलिंग (Cycling)', hi: 'साइकिलिंग (Cycling)'),
  WorkoutType(id: 'hiit', met: 10.0, mr: 'दोरी उड्या / HIIT', hi: 'रस्सी कूद / HIIT'),
];

WorkoutType findWorkoutType(String id) {
  return kWorkoutTypes.firstWhere((w) => w.id == id, orElse: () => kWorkoutTypes.first);
}

class MealPreset {
  final String id;
  final int cal;
  final int protein;
  final String mr;
  final String hi;

  const MealPreset({
    required this.id,
    required this.cal,
    required this.protein,
    required this.mr,
    required this.hi,
  });

  String label(String lang) => lang == 'hi' ? hi : mr;
}

const List<MealPreset> kMealPresets = [
  MealPreset(id: 'poha', cal: 250, protein: 6, mr: 'कांदा पोहे (1 प्लेट)', hi: 'पोहा (1 प्लेट)'),
  MealPreset(id: 'roti', cal: 380, protein: 12, mr: '2 चपाती + भाजी', hi: '2 रोटी + सब्जी'),
  MealPreset(id: 'dalrice', cal: 410, protein: 14, mr: 'डाळ-भात (1 वाटी)', hi: 'दाल-चावल (1 बाउल)'),
  MealPreset(id: 'eggs', cal: 210, protein: 18, mr: '3 उकडलेली अंडी', hi: '3 उबले अंडे'),
  MealPreset(id: 'paneer', cal: 265, protein: 18, mr: 'पनीर भुर्जी (100g)', hi: 'पनीर भुर्जी (100g)'),
  MealPreset(id: 'fruit', cal: 120, protein: 2, mr: 'फळे / केळी-सफरचंद', hi: 'फल / केला-सेब'),
];

class WorkoutLog {
  final int id;
  final String typeId;
  final int mins;
  final int calories;
  final String time;

  const WorkoutLog({
    required this.id,
    required this.typeId,
    required this.mins,
    required this.calories,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'typeId': typeId,
        'mins': mins,
        'calories': calories,
        'time': time,
      };

  factory WorkoutLog.fromJson(Map<String, dynamic> json) => WorkoutLog(
        id: (json['id'] as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch,
        typeId: (json['typeId'] as String?) ?? 'walk',
        mins: (json['mins'] as num?)?.toInt() ?? 15,
        calories: (json['calories'] as num?)?.toInt() ?? 90,
        time: (json['time'] as String?) ?? '07:00 AM',
      );
}

class MealLog {
  final int id;
  final String nameMr;
  final String nameHi;
  final int cal;
  final int protein;
  final String time;

  const MealLog({
    required this.id,
    required this.nameMr,
    required this.nameHi,
    required this.cal,
    required this.protein,
    required this.time,
  });

  String label(String lang) => lang == 'hi' ? nameHi : nameMr;

  Map<String, dynamic> toJson() => {
        'id': id,
        'nameMr': nameMr,
        'nameHi': nameHi,
        'cal': cal,
        'protein': protein,
        'time': time,
      };

  factory MealLog.fromJson(Map<String, dynamic> json) => MealLog(
        id: (json['id'] as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch,
        nameMr: (json['nameMr'] as String?) ?? 'जेवण',
        nameHi: (json['nameHi'] as String?) ?? 'भोजन',
        cal: (json['cal'] as num?)?.toInt() ?? 250,
        protein: (json['protein'] as num?)?.toInt() ?? 8,
        time: (json['time'] as String?) ?? '09:00 AM',
      );
}

class DailyGoals {
  final int steps;
  final double sleepHours;
  final int waterGlasses;
  final int calories;

  const DailyGoals({
    required this.steps,
    required this.sleepHours,
    required this.waterGlasses,
    required this.calories,
  });

  Map<String, dynamic> toJson() => {
        'steps': steps,
        'sleepHours': sleepHours,
        'waterGlasses': waterGlasses,
        'calories': calories,
      };

  factory DailyGoals.fromJson(Map<String, dynamic> json) => DailyGoals(
        steps: (json['steps'] as num?)?.toInt() ?? 8000,
        sleepHours: (json['sleepHours'] as num?)?.toDouble() ?? 8.0,
        waterGlasses: (json['waterGlasses'] as num?)?.toInt() ?? 8,
        calories: (json['calories'] as num?)?.toInt() ?? 400,
      );
}
