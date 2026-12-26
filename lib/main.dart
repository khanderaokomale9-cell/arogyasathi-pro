import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/main_shell.dart';
import 'state/fitness_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = FitnessController();
  await controller.load();
  runApp(ArogyaSathiProApp(controller: controller));
}

class ArogyaSathiProApp extends StatelessWidget {
  final FitnessController controller;
  const ArogyaSathiProApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'आरोग्यसाथी Pro',
          locale: Locale(controller.lang),
          supportedLocales: const [Locale('mr'), Locale('hi')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF10B981)),
          ),
          home: MainShell(controller: controller),
        );
      },
    );
  }
}
