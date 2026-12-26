import 'package:flutter/material.dart';
import '../models/fitness_models.dart';
import '../state/fitness_controller.dart';

class WorkoutScreen extends StatefulWidget {
  final FitnessController controller;
  const WorkoutScreen({super.key, required this.controller});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  String _manualType = 'surya';
  final TextEditingController _minsCtrl = TextEditingController(text: '20');

  @override
  void dispose() {
    _minsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final s = c.strings;
    final mm = (c.timerSeconds ~/ 60).toString().padLeft(2, '0');
    final ss = (c.timerSeconds % 60).toString().padLeft(2, '0');
    final estCal = c.workoutCaloriesFor(c.timerWorkoutTypeId, c.timerSeconds / 60.0);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Text(s.workoutHeader, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        Text(s.workoutSub, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        const SizedBox(height: 14),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                DropdownButton<String>(
                  value: c.timerWorkoutTypeId,
                  isExpanded: true,
                  items: kWorkoutTypes.map((w) => DropdownMenuItem(value: w.id, child: Text(w.label(c.lang)))).toList(),
                  onChanged: (v) {
                    if (v != null) c.setTimerWorkoutType(v);
                  },
                ),
                const SizedBox(height: 8),
                Text('$mm:$ss', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900)),
                Text(s.timerCalEst(estCal), style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: c.toggleWorkoutTimer,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF059669)),
                        child: Text(c.isTimerRunning ? s.timerPause : s.timerStart),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: c.timerSeconds >= 5 ? c.saveTimedWorkout : null,
                      child: Text(s.timerSave),
                    ),
                    const SizedBox(width: 6),
                    IconButton.filledTonal(onPressed: c.resetWorkoutTimer, icon: const Icon(Icons.refresh_rounded)),
                  ],
                ),
              ],
            ),
          ),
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
                Text(s.quickLogTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _manualType,
                  decoration: InputDecoration(labelText: s.workoutType, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                  items: kWorkoutTypes.map((w) => DropdownMenuItem(value: w.id, child: Text(w.label(c.lang)))).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _manualType = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _minsCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: s.workoutMins, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      final m = int.tryParse(_minsCtrl.text.trim()) ?? 20;
                      c.logManualWorkout(_manualType, m);
                    },
                    style: FilledButton.styleFrom(backgroundColor: const Color(0xFFF97316)),
                    child: Text(s.addWorkoutBtn),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(s.todayWorkouts, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        if (c.workouts.isEmpty)
          Text(s.noWorkouts, style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)))
        else
          ...c.workouts.map((w) {
            final wt = findWorkoutType(w.typeId);
            return Card(
              elevation: 0,
              color: Colors.white,
              child: ListTile(
                title: Text(wt.label(c.lang), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                subtitle: Text('${w.mins} ${s.minUnit} • ${w.calories} kcal • ${w.time}', style: const TextStyle(fontSize: 11)),
                trailing: IconButton(icon: const Icon(Icons.delete_outline_rounded), onPressed: () => c.deleteWorkout(w.id)),
              ),
            );
          }),
      ],
    );
  }
}
