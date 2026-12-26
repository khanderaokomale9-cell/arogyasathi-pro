import 'package:flutter/material.dart';
import '../state/fitness_controller.dart';

class GoalsScreen extends StatefulWidget {
  final FitnessController controller;
  const GoalsScreen({super.key, required this.controller});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  late final TextEditingController _stepsCtrl;
  late final TextEditingController _sleepCtrl;
  late final TextEditingController _waterCtrl;
  late final TextEditingController _calCtrl;

  @override
  void initState() {
    super.initState();
    final g = widget.controller.goals;
    _stepsCtrl = TextEditingController(text: '${g.steps}');
    _sleepCtrl = TextEditingController(text: g.sleepHours.toStringAsFixed(1));
    _waterCtrl = TextEditingController(text: '${g.waterGlasses}');
    _calCtrl = TextEditingController(text: '${g.calories}');
  }

  @override
  void dispose() {
    _stepsCtrl.dispose();
    _sleepCtrl.dispose();
    _waterCtrl.dispose();
    _calCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final s = c.strings;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Text(s.goalsHeader, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        Text(s.goalsSub, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        const SizedBox(height: 14),
        Card(
          elevation: 0,
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: ChoiceChip(label: const Text('मराठी (Marathi)'), selected: c.lang == 'mr', onSelected: (_) => c.setLanguage('mr')),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(label: const Text('हिंदी (Hindi)'), selected: c.lang == 'hi', onSelected: (_) => c.setLanguage('hi')),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                TextField(controller: _stepsCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.goalSteps)),
                TextField(controller: _sleepCtrl, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: InputDecoration(labelText: s.goalSleep)),
                TextField(controller: _waterCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.goalWater)),
                TextField(controller: _calCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.goalCal)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      c.updateGoals(
                        stepsGoal: int.tryParse(_stepsCtrl.text.trim()) ?? c.goals.steps,
                        sleepGoal: double.tryParse(_sleepCtrl.text.trim()) ?? c.goals.sleepHours,
                        waterGoal: int.tryParse(_waterCtrl.text.trim()) ?? c.goals.waterGlasses,
                        calGoal: int.tryParse(_calCtrl.text.trim()) ?? c.goals.calories,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.savedToast)));
                    },
                    child: Text(s.saveGoalsBtn),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: Colors.white,
          child: Column(
            children: [
              SwitchListTile.adaptive(title: Text(s.remWater, style: const TextStyle(fontSize: 13)), value: c.reminderWater, onChanged: (v) => c.setReminders(water: v)),
              SwitchListTile.adaptive(title: Text(s.remWorkout, style: const TextStyle(fontSize: 13)), value: c.reminderWorkout, onChanged: (v) => c.setReminders(workout: v)),
              SwitchListTile.adaptive(title: Text(s.remSleep, style: const TextStyle(fontSize: 13)), value: c.reminderSleep, onChanged: (v) => c.setReminders(sleep: v)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: c.resetTodayData,
          style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFE11D48)),
          child: Text(s.resetDataBtn),
        ),
      ],
    );
  }
}
