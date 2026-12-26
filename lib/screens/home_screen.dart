import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../state/fitness_controller.dart';

class HomeScreen extends StatelessWidget {
  final FitnessController controller;
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({super.key, required this.controller, required this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    final s = controller.strings;
    final stepPct = (controller.steps / math.max(1, controller.goals.steps)).clamp(0.0, 1.0);
    final sleepMins = controller.sleepMinutes;
    final sleepPct = (sleepMins / math.max(1, controller.goals.sleepHours * 60)).clamp(0.0, 1.0);
    final deepMins = (sleepMins * 0.22).round();
    final remMins = (sleepMins * 0.20).round();
    final lightMins = math.max(0, sleepMins - deepMins - remMins);
    final waterPct = (controller.waterGlasses / math.max(1, controller.goals.waterGlasses)).clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.greeting, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                Text(s.todayTitle, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              ],
            ),
            Chip(
              avatar: const Icon(Icons.local_fire_department_rounded, size: 16, color: Color(0xFFF59E0B)),
              label: Text(s.streak(controller.streak), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
              backgroundColor: const Color(0xFFFFFBEB),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Steps & Accurate Biometrics Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF0F172A), Color(0xFF064E3B)]),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 108,
                    height: 108,
                    child: CustomPaint(
                      painter: _RingPainter(progress: stepPct),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('${controller.steps}', style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800)),
                            Text('/ ${controller.goals.steps}', style: const TextStyle(color: Color(0xFFA7F3D0), fontSize: 10)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      children: [
                        _StatRow(label: s.calories, value: '${controller.totalCaloriesBurned} kcal'),
                        const SizedBox(height: 6),
                        _StatRow(label: s.activeMin, value: '${controller.activeMinutes} ${s.minUnit}'),
                        const SizedBox(height: 6),
                        _StatRow(label: s.distance, value: '${controller.distanceKm.toStringAsFixed(2)} km'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () => controller.addSteps(500),
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white24)),
                    child: const Text('+500'),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () => controller.addSteps(1000),
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white24)),
                    child: const Text('+1,000'),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: controller.toggleLiveWalk,
                    style: FilledButton.styleFrom(backgroundColor: const Color(0xFF10B981), foregroundColor: const Color(0xFF022C22)),
                    child: Text(controller.isWalking ? s.liveWalkStop : s.liveWalkStart, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Sleep Tracker Card
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.sleepTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                        Text(s.sleepGoal(controller.goals.sleepHours), style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                      ],
                    ),
                    Chip(
                      label: Text(controller.formatHrsMins(sleepMins), style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF4338CA))),
                      backgroundColor: const Color(0xFFEEF2FF),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: sleepPct, minHeight: 8, borderRadius: BorderRadius.circular(99), color: const Color(0xFF6366F1), backgroundColor: const Color(0xFFE0E7FF)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final picked = await showTimePicker(context: context, initialTime: controller.bedTime);
                          if (picked != null) controller.updateSleep(bed: picked);
                        },
                        child: Text('${s.bedTime}: ${controller.bedTime.format(context)}', style: const TextStyle(fontSize: 11)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final picked = await showTimePicker(context: context, initialTime: controller.wakeTime);
                          if (picked != null) controller.updateSleep(wake: picked);
                        },
                        child: Text('${s.wakeTime}: ${controller.wakeTime.format(context)}', style: const TextStyle(fontSize: 11)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(s.sleepDeep(controller.formatHrsMins(deepMins)), style: const TextStyle(fontSize: 11, color: Color(0xFF3730A3))),
                    Text(s.sleepRem(controller.formatHrsMins(remMins)), style: const TextStyle(fontSize: 11, color: Color(0xFF3730A3))),
                    Text(s.sleepLight(controller.formatHrsMins(lightMins)), style: const TextStyle(fontSize: 11, color: Color(0xFF3730A3))),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Water Tracker Card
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
                    Text(s.waterTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                    Text('${controller.waterGlasses} / ${controller.goals.waterGlasses} (${controller.waterGlasses * 250} ml)',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF0284C7))),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: waterPct, minHeight: 8, borderRadius: BorderRadius.circular(99), color: const Color(0xFF0EA5E9), backgroundColor: const Color(0xFFE0F2FE)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    OutlinedButton(onPressed: controller.removeWaterGlass, child: const Icon(Icons.remove_rounded, size: 18)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: controller.addWaterGlass,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF0EA5E9)),
                        child: Text(s.addWater),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Heart Rate & Diet Summary Row
        Row(
          children: [
            Expanded(
              child: Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.heartRate, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                      Text('${controller.heartRate} BPM', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(child: OutlinedButton(onPressed: () => controller.changeHeartRate(-2), child: const Text('-'))),
                          const SizedBox(width: 6),
                          Expanded(child: OutlinedButton(onPressed: () => controller.changeHeartRate(2), child: const Text('+'))),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.intakeCard, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                      Text('${controller.totalCaloriesConsumed} kcal', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => onNavigateTab(2),
                          style: FilledButton.styleFrom(backgroundColor: const Color(0xFFF59E0B)),
                          child: Text(s.quickLogMeal, style: const TextStyle(fontSize: 11)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFFE2E8F0), fontSize: 11)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  _RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 8;
    canvas.drawCircle(center, radius, Paint()..color = Colors.white12..strokeWidth = 9..style = PaintingStyle.stroke);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()..color = const Color(0xFF34D399)..strokeWidth = 9..strokeCap = StrokeCap.round..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) => oldDelegate.progress != progress;
}
