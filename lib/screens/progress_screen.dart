import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../state/fitness_controller.dart';

class ProgressScreen extends StatefulWidget {
  final FitnessController controller;
  const ProgressScreen({super.key, required this.controller});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  String _metric = 'steps';
  late final TextEditingController _hCtrl;
  late final TextEditingController _wCtrl;
  late final TextEditingController _aCtrl;
  late String _gender;

  @override
  void initState() {
    super.initState();
    _hCtrl = TextEditingController(text: widget.controller.heightCm.toStringAsFixed(0));
    _wCtrl = TextEditingController(text: widget.controller.weightKg.toStringAsFixed(1));
    _aCtrl = TextEditingController(text: '${widget.controller.age}');
    _gender = widget.controller.gender;
  }

  @override
  void dispose() {
    _hCtrl.dispose();
    _wCtrl.dispose();
    _aCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final s = c.strings;

    final List<double> series;
    final Color barColor;
    final Color todayColor;
    if (_metric == 'sleep') {
      series = [...c.historySleep, double.parse((c.sleepMinutes / 60.0).toStringAsFixed(1))];
      barColor = const Color(0xFFA5B4FC);
      todayColor = const Color(0xFF4F46E5);
    } else if (_metric == 'water') {
      series = [...c.historyWater.map((e) => e.toDouble()), c.waterGlasses.toDouble()];
      barColor = const Color(0xFF7DD3FC);
      todayColor = const Color(0xFF0284C7);
    } else if (_metric == 'cal') {
      series = [...c.historyCalories.map((e) => e.toDouble()), c.totalCaloriesBurned.toDouble()];
      barColor = const Color(0xFFFDBA74);
      todayColor = const Color(0xFFEA580C);
    } else {
      series = [...c.historySteps.map((e) => e.toDouble()), c.steps.toDouble()];
      barColor = const Color(0xFF6EE7B7);
      todayColor = const Color(0xFF059669);
    }

    final best = series.reduce(math.max);
    final maxY = math.max(10.0, best * 1.2);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Text(s.progressHeader, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        Text(s.progressSub, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        const SizedBox(height: 14),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Wrap(
                  spacing: 6,
                  children: [
                    ChoiceChip(label: Text(s.chartSteps), selected: _metric == 'steps', onSelected: (_) => setState(() => _metric = 'steps')),
                    ChoiceChip(label: Text(s.chartSleep), selected: _metric == 'sleep', onSelected: (_) => setState(() => _metric = 'sleep')),
                    ChoiceChip(label: Text(s.chartWater), selected: _metric == 'water', onSelected: (_) => setState(() => _metric = 'water')),
                    ChoiceChip(label: Text(s.chartCal), selected: _metric == 'cal', onSelected: (_) => setState(() => _metric = 'cal')),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 185,
                  child: BarChart(
                    BarChartData(
                      maxY: maxY,
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (v, _) {
                              final i = v.toInt();
                              if (i < 0 || i >= s.days.length) return const SizedBox.shrink();
                              return Text(s.days[i], style: const TextStyle(fontSize: 10));
                            },
                          ),
                        ),
                      ),
                      barGroups: List.generate(series.length, (i) {
                        return BarChartGroupData(
                          x: i,
                          barRods: [BarChartRodData(toY: series[i], color: i == 6 ? todayColor : barColor, width: 16, borderRadius: BorderRadius.circular(6))],
                        );
                      }),
                    ),
                  ),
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
                Text(s.bmiTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: TextField(controller: _hCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.heightCm, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
                    const SizedBox(width: 8),
                    Expanded(child: TextField(controller: _wCtrl, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: InputDecoration(labelText: s.weightKg, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: TextField(controller: _aCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.ageYrs, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _gender,
                        decoration: InputDecoration(labelText: s.gender, isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                        items: [
                          DropdownMenuItem(value: 'male', child: Text(s.genderMale)),
                          DropdownMenuItem(value: 'female', child: Text(s.genderFemale)),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _gender = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${s.yourBmi}: ${c.bmi.toStringAsFixed(1)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                        Text('BMR: ${c.bmr} kcal • TDEE: ${c.tdee} kcal', style: const TextStyle(fontSize: 11, color: Color(0xFF047857), fontWeight: FontWeight.w700)),
                      ],
                    ),
                    FilledButton(
                      onPressed: () {
                        c.updateBiometrics(
                          h: double.tryParse(_hCtrl.text.trim()) ?? c.heightCm,
                          w: double.tryParse(_wCtrl.text.trim()) ?? c.weightKg,
                          a: int.tryParse(_aCtrl.text.trim()) ?? c.age,
                          g: _gender,
                        );
                      },
                      child: Text(s.updateBmi),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
