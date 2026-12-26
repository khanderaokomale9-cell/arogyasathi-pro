import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_strings.dart';
import '../models/fitness_models.dart';

class FitnessController extends ChangeNotifier {
  static const String _storageKey = 'arogyasathi_pro_state_v2';

  String lang = 'mr';
  int streak = 5;
  int steps = 5250;
  int waterGlasses = 5;
  int heartRate = 72;
  TimeOfDay bedTime = const TimeOfDay(hour: 23, minute: 0);
  TimeOfDay wakeTime = const TimeOfDay(hour: 6, minute: 30);

  DailyGoals goals = const DailyGoals(steps: 8000, sleepHours: 8.0, waterGlasses: 8, calories: 400);
  double heightCm = 170;
  double weightKg = 66;
  int age = 26;
  String gender = 'male';

  bool reminderWater = true;
  bool reminderWorkout = true;
  bool reminderSleep = true;

  List<WorkoutLog> workouts = [
    const WorkoutLog(id: 101, typeId: 'surya', mins: 15, calories: 99, time: '07:15 AM'),
  ];

  List<MealLog> meals = [
    const MealLog(id: 201, nameMr: 'कांदा पोहे (1 प्लेट)', nameHi: 'पोहा (1 प्लेट)', cal: 250, protein: 6, time: '08:30 AM'),
    const MealLog(id: 202, nameMr: '2 चपाती + भाजी', nameHi: '2 रोटी + सब्जी', cal: 380, protein: 12, time: '01:00 PM'),
  ];

  final List<int> historySteps = [6200, 7800, 5400, 8900, 9200, 7100];
  final List<double> historySleep = [7.2, 7.8, 6.5, 8.0, 7.5, 8.2];
  final List<int> historyWater = [7, 8, 6, 8, 9, 7];
  final List<int> historyCalories = [310, 420, 260, 480, 510, 350];

  Timer? _walkTimer;
  bool get isWalking => _walkTimer != null;

  Timer? _workoutTimer;
  int timerSeconds = 0;
  String timerWorkoutTypeId = 'walk';
  bool get isTimerRunning => _workoutTimer != null;

  AppStrings get strings => AppStrings(lang);

  // Accurate biometric calculations
  double get strideMeters => (heightCm * (gender == 'female' ? 0.413 : 0.415)) / 100.0;
  double get distanceKm => (steps * strideMeters) / 1000.0;
  int get stepCalories => (distanceKm * weightKg * 0.75).round();

  int workoutCaloriesFor(String typeId, double minutes) {
    final wt = findWorkoutType(typeId);
    return (wt.met * weightKg * (minutes / 60.0)).round();
  }

  int get totalCaloriesBurned {
    final wCal = workouts.fold<int>(0, (sum, w) => sum + w.calories);
    return stepCalories + wCal;
  }

  int get activeMinutes {
    final stepMins = (steps / 105).round();
    final wMins = workouts.fold<int>(0, (sum, w) => sum + w.mins);
    return stepMins + wMins;
  }

  int get sleepMinutes {
    final start = bedTime.hour * 60 + bedTime.minute;
    var end = wakeTime.hour * 60 + wakeTime.minute;
    if (end <= start) end += 24 * 60;
    return end - start;
  }

  String formatHrsMins(int mins) {
    final h = mins ~/ 60;
    final m = (mins % 60).toString().padLeft(2, '0');
    return '${h}h ${m}m';
  }

  double get bmi {
    final hm = heightCm / 100.0;
    return hm > 0 ? weightKg / (hm * hm) : 0;
  }

  int get bmr {
    final base = 10 * weightKg + 6.25 * heightCm - 5 * age;
    return (gender == 'female' ? base - 161 : base + 5).round();
  }

  int get tdee => (bmr * 1.375).round();

  int get totalCaloriesConsumed => meals.fold<int>(0, (s, m) => s + m.cal);
  int get totalProteinGrams => meals.fold<int>(0, (s, m) => s + m.protein);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      lang = (map['lang'] as String?) ?? 'mr';
      steps = (map['steps'] as num?)?.toInt() ?? 5250;
      waterGlasses = (map['waterGlasses'] as num?)?.toInt() ?? 5;
      heartRate = (map['heartRate'] as num?)?.toInt() ?? 72;
      heightCm = (map['heightCm'] as num?)?.toDouble() ?? 170;
      weightKg = (map['weightKg'] as num?)?.toDouble() ?? 66;
      age = (map['age'] as num?)?.toInt() ?? 26;
      gender = (map['gender'] as String?) ?? 'male';
      bedTime = TimeOfDay(
        hour: (map['bedH'] as num?)?.toInt() ?? 23,
        minute: (map['bedM'] as num?)?.toInt() ?? 0,
      );
      wakeTime = TimeOfDay(
        hour: (map['wakeH'] as num?)?.toInt() ?? 6,
        minute: (map['wakeM'] as num?)?.toInt() ?? 30,
      );
      if (map['goals'] is Map<String, dynamic>) {
        goals = DailyGoals.fromJson(map['goals'] as Map<String, dynamic>);
      }
      if (map['workouts'] is List) {
        workouts = (map['workouts'] as List)
            .whereType<Map<String, dynamic>>()
            .map(WorkoutLog.fromJson)
            .toList();
      }
      if (map['meals'] is List) {
        meals = (map['meals'] as List)
            .whereType<Map<String, dynamic>>()
            .map(MealLog.fromJson)
            .toList();
      }
      notifyListeners();
    } catch (_) {}
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode({
        'lang': lang,
        'steps': steps,
        'waterGlasses': waterGlasses,
        'heartRate': heartRate,
        'heightCm': heightCm,
        'weightKg': weightKg,
        'age': age,
        'gender': gender,
        'bedH': bedTime.hour,
        'bedM': bedTime.minute,
        'wakeH': wakeTime.hour,
        'wakeM': wakeTime.minute,
        'goals': goals.toJson(),
        'workouts': workouts.map((w) => w.toJson()).toList(),
        'meals': meals.map((m) => m.toJson()).toList(),
      }),
    );
  }

  void setLanguage(String newLang) {
    lang = newLang;
    _save();
    notifyListeners();
  }

  void addSteps(int delta) {
    steps = (steps + delta).clamp(0, 200000);
    _save();
    notifyListeners();
  }

  void toggleLiveWalk() {
    if (_walkTimer != null) {
      _walkTimer?.cancel();
      _walkTimer = null;
    } else {
      _walkTimer = Timer.periodic(const Duration(milliseconds: 900), (_) {
        steps += 3;
        _save();
        notifyListeners();
      });
    }
    notifyListeners();
  }

  void updateSleep({TimeOfDay? bed, TimeOfDay? wake}) {
    if (bed != null) bedTime = bed;
    if (wake != null) wakeTime = wake;
    _save();
    notifyListeners();
  }

  void changeHeartRate(int delta) {
    heartRate = (heartRate + delta).clamp(40, 180);
    _save();
    notifyListeners();
  }

  void addWaterGlass() {
    waterGlasses = (waterGlasses + 1).clamp(0, 30);
    _save();
    notifyListeners();
  }

  void removeWaterGlass() {
    if (waterGlasses > 0) {
      waterGlasses -= 1;
      _save();
      notifyListeners();
    }
  }

  void setTimerWorkoutType(String id) {
    timerWorkoutTypeId = id;
    notifyListeners();
  }

  void toggleWorkoutTimer() {
    if (_workoutTimer != null) {
      _workoutTimer?.cancel();
      _workoutTimer = null;
    } else {
      _workoutTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        timerSeconds += 1;
        notifyListeners();
      });
    }
    notifyListeners();
  }

  void resetWorkoutTimer() {
    _workoutTimer?.cancel();
    _workoutTimer = null;
    timerSeconds = 0;
    notifyListeners();
  }

  bool saveTimedWorkout() {
    if (timerSeconds < 5) return false;
    _workoutTimer?.cancel();
    _workoutTimer = null;
    final mins = (timerSeconds / 60).round().clamp(1, 300);
    final cals = workoutCaloriesFor(timerWorkoutTypeId, timerSeconds / 60.0).clamp(5, 4000);
    workouts.insert(
      0,
      WorkoutLog(id: DateTime.now().millisecondsSinceEpoch, typeId: timerWorkoutTypeId, mins: mins, calories: cals, time: _nowStr()),
    );
    timerSeconds = 0;
    _save();
    notifyListeners();
    return true;
  }

  void logManualWorkout(String typeId, int mins) {
    final safeMins = mins.clamp(1, 240);
    final cals = workoutCaloriesFor(typeId, safeMins.toDouble());
    workouts.insert(
      0,
      WorkoutLog(id: DateTime.now().millisecondsSinceEpoch, typeId: typeId, mins: safeMins, calories: cals, time: _nowStr()),
    );
    _save();
    notifyListeners();
  }

  void deleteWorkout(int id) {
    workouts.removeWhere((w) => w.id == id);
    _save();
    notifyListeners();
  }

  void addPresetMeal(MealPreset p) {
    meals.insert(
      0,
      MealLog(id: DateTime.now().millisecondsSinceEpoch, nameMr: p.mr, nameHi: p.hi, cal: p.cal, protein: p.protein, time: _nowStr()),
    );
    _save();
    notifyListeners();
  }

  void addCustomMeal(String name, int cal, int protein) {
    meals.insert(
      0,
      MealLog(id: DateTime.now().millisecondsSinceEpoch, nameMr: name, nameHi: name, cal: cal, protein: protein, time: _nowStr()),
    );
    _save();
    notifyListeners();
  }

  void deleteMeal(int id) {
    meals.removeWhere((m) => m.id == id);
    _save();
    notifyListeners();
  }

  void updateBiometrics({required double h, required double w, required int a, required String g}) {
    heightCm = h.clamp(100, 240);
    weightKg = w.clamp(25, 200);
    age = a.clamp(12, 100);
    gender = g;
    _save();
    notifyListeners();
  }

  void updateGoals({required int stepsGoal, required double sleepGoal, required int waterGoal, required int calGoal}) {
    goals = DailyGoals(
      steps: stepsGoal.clamp(1000, 30000),
      sleepHours: sleepGoal.clamp(4.0, 12.0),
      waterGlasses: waterGoal.clamp(4, 20),
      calories: calGoal.clamp(100, 2000),
    );
    _save();
    notifyListeners();
  }

  void setReminders({bool? water, bool? workout, bool? sleep}) {
    if (water != null) reminderWater = water;
    if (workout != null) reminderWorkout = workout;
    if (sleep != null) reminderSleep = sleep;
    _save();
    notifyListeners();
  }

  void resetTodayData() {
    _walkTimer?.cancel();
    _walkTimer = null;
    steps = 0;
    waterGlasses = 0;
    workouts = [];
    meals = [];
    _save();
    notifyListeners();
  }

  String _nowStr() {
    final now = DateTime.now();
    final h = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final m = now.minute.toString().padLeft(2, '0');
    return '$h:$m ${now.hour >= 12 ? 'PM' : 'AM'}';
  }

  @override
  void dispose() {
    _walkTimer?.cancel();
    _workoutTimer?.cancel();
    super.dispose();
  }
}
