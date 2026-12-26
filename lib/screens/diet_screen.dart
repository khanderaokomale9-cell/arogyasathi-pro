import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/fitness_models.dart';
import '../state/fitness_controller.dart';

class DietScreen extends StatefulWidget {
  final FitnessController controller;
  const DietScreen({super.key, required this.controller});

  @override
  State<DietScreen> createState() => _DietScreenState();
}

class _DietScreenState extends State<DietScreen> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _calCtrl = TextEditingController();
  final TextEditingController _protCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _calCtrl.dispose();
    _protCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final s = c.strings;
    final tdee = c.tdee;
    final consumed = c.totalCaloriesConsumed;
    final remaining = math.max(0, tdee - consumed);
    final pct = (consumed / math.max(1, tdee)).clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Text(s.dietHeader, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        Text(s.dietSub, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        const SizedBox(height: 14),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.calGoalDiet, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                        Text('$tdee kcal', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(s.calRemaining, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                        Text('$remaining kcal', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF059669))),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: pct, minHeight: 9, borderRadius: BorderRadius.circular(99), color: const Color(0xFFF59E0B), backgroundColor: const Color(0xFFFEF3C7)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('${s.dietConsumed}: $consumed kcal', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                    Text('${s.dietBurned}: ${c.totalCaloriesBurned} kcal', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                    Text('${s.dietProtein}: ${c.totalProteinGrams}g', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF059669))),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(s.quickMealsTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: kMealPresets.map((p) {
            return ActionChip(
              label: Text('${p.label(c.lang)} (${p.cal} kcal)', style: const TextStyle(fontSize: 11)),
              onPressed: () => c.addPresetMeal(p),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.customMealTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: s.mealName, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: TextField(controller: _calCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.mealCal, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
                    const SizedBox(width: 8),
                    Expanded(child: TextField(controller: _protCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.mealProt, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      final name = _nameCtrl.text.trim();
                      final cal = int.tryParse(_calCtrl.text.trim()) ?? 0;
                      final prot = int.tryParse(_protCtrl.text.trim()) ?? 0;
                      if (name.isNotEmpty && cal > 0) {
                        c.addCustomMeal(name, cal, prot);
                        _nameCtrl.clear();
                        _calCtrl.clear();
                        _protCtrl.clear();
                      }
                    },
                    child: Text(s.addMealBtn),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(s.todayMeals, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        if (c.meals.isEmpty)
          Text(s.noMeals, style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)))
        else
          ...c.meals.map((m) => Card(
                elevation: 0,
                color: Colors.white,
                child: ListTile(
                  title: Text(m.label(c.lang), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                  subtitle: Text('${m.cal} kcal • ${m.protein}g P • ${m.time}', style: const TextStyle(fontSize: 11)),
                  trailing: IconButton(icon: const Icon(Icons.delete_outline_rounded), onPressed: () => c.deleteMeal(m.id)),
                ),
              )),
      ],
    );
  }
}
