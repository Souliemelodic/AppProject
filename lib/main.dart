import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pedometer/pedometer.dart';

void main() {
  runApp(const SteplyApp());
}

class SteplyApp extends StatelessWidget {
  const SteplyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Steply',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE35D3F),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F5F0),
      ),
      home: const StepDashboard(),
    );
  }
}

class StepDashboard extends StatefulWidget {
  const StepDashboard({super.key});

  @override
  State<StepDashboard> createState() => _StepDashboardState();
}

class _StepDashboardState extends State<StepDashboard> {
  static const int _goal = 10000;
  int _steps = 0;
  int? _sensorBaseline;
  String _sensorMessage = 'Connecting to step sensor...';
  StreamSubscription<StepCount>? _stepSubscription;

  @override
  void initState() {
    super.initState();
    _startStepSensor();
  }

  void _startStepSensor() {
    if (kIsWeb) {
      setState(() => _sensorMessage = 'Step sensor is available on Android and iPhone');
      return;
    }
    _stepSubscription = Pedometer.stepCountStream.listen(
      _onStepCount,
      onError: (_) => setState(() => _sensorMessage = 'Allow motion access to count steps'),
      cancelOnError: false,
    );
  }

  void _onStepCount(StepCount event) {
    _sensorBaseline ??= event.steps;
    final todaySteps = event.steps - _sensorBaseline!;
    if (!mounted) return;
    setState(() {
      _steps = todaySteps < 0 ? 0 : todaySteps;
      _sensorMessage = 'Counting steps automatically';
    });
  }

  @override
  void dispose() {
    _stepSubscription?.cancel();
    super.dispose();
  }

  String get _formattedSteps => _steps.toString().replaceAllMapped(
        RegExp(r'(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );

  @override
  Widget build(BuildContext context) {
    final progress = (_steps / _goal).clamp(0.0, 1.0);
    final remaining = (_goal - _steps).clamp(0, _goal);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 28),
              _dateRow(),
              const SizedBox(height: 16),
              _progressCard(progress, remaining),
              const SizedBox(height: 16),
              _metricRow(),
              const SizedBox(height: 24),
              _sensorStatus(),
              const SizedBox(height: 28),
              _activitySection(),
              if (kIsWeb) ...[
                const SizedBox(height: 26),
                _webTestButton(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('GOOD MORNING', style: TextStyle(fontSize: 11, letterSpacing: 1.8, fontWeight: FontWeight.w700, color: Color(0xFF8A8882))),
              SizedBox(height: 5),
              Text('Keep moving.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800, color: Color(0xFF20201E))),
            ],
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: const Color(0xFFFFE6D5), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.person_outline_rounded, color: Color(0xFFE35D3F), size: 26),
          ),
        ],
      );

  Widget _dateRow() => const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('TODAY', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.1, color: Color(0xFF6F6D67))),
          Row(children: [
            Icon(Icons.local_fire_department_rounded, size: 18, color: Color(0xFFE35D3F)),
            SizedBox(width: 4),
            Text('4 day streak', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF6F6D67))),
          ]),
        ],
      );

  Widget _progressCard(double progress, int remaining) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: const Color(0xFF20201E), borderRadius: BorderRadius.circular(25)),
        child: Row(children: [
          SizedBox(
            width: 148,
            height: 148,
            child: Stack(alignment: Alignment.center, children: [
              SizedBox(width: 148, height: 148, child: CircularProgressIndicator(value: progress, strokeWidth: 11, backgroundColor: const Color(0xFF484641), color: const Color(0xFFFFB27D), strokeCap: StrokeCap.round)),
              Column(mainAxisSize: MainAxisSize.min, children: [
                Text(_formattedSteps, style: const TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w800)),
                const Text('STEPS', style: TextStyle(color: Color(0xFFA8A49C), fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.4)),
              ]),
            ]),
          ),
          const SizedBox(width: 22),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Daily goal', style: TextStyle(color: Color(0xFFA8A49C), fontSize: 13)),
            const SizedBox(height: 6),
            Text('${(progress * 100).round()}%', style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text('$remaining steps to go', style: const TextStyle(color: Color(0xFFFFB27D), fontSize: 12, fontWeight: FontWeight.w700)),
          ])),
        ]),
      );

  Widget _metricRow() => Row(children: [
        _metricCard(Icons.route_rounded, '${(_steps * 0.0007).toStringAsFixed(1)} km', 'DISTANCE'),
        const SizedBox(width: 12),
        _metricCard(Icons.bolt_rounded, '${(_steps * 0.045).round()} kcal', 'CALORIES'),
      ]);

  Widget _metricCard(IconData icon, String value, String label) => Expanded(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 17, 10, 16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: const Color(0xFFE35D3F), size: 22),
            const SizedBox(height: 13),
            Text(value, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Color(0xFF20201E))),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.w700, color: Color(0xFF8A8882))),
          ]),
        ),
      );

  Widget _sensorStatus() => Row(children: [
        Icon(kIsWeb ? Icons.info_outline_rounded : Icons.directions_walk_rounded, size: 18, color: const Color(0xFFE35D3F)),
        const SizedBox(width: 8),
        Expanded(child: Text(_sensorMessage, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF6F6D67)))),
      ]);

  Widget _activitySection() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('This week', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF20201E))),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 19, 16, 15),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (final height in [0.62, 0.78, 0.52, 0.89, 0.68, 0.35, 0.0])
              Container(width: 18, height: 104 * height + 8, decoration: BoxDecoration(color: const Color(0xFFFFC9A8), borderRadius: BorderRadius.circular(9))),
          ]),
        ),
      ]);

  Widget _webTestButton() => SizedBox(
        width: double.infinity,
        height: 58,
        child: ElevatedButton.icon(
          onPressed: () => setState(() => _steps += 100),
          icon: const Icon(Icons.add_rounded),
          label: const Text('ADD 100 STEPS FOR TESTING', style: TextStyle(fontSize: 12, letterSpacing: 1.0, fontWeight: FontWeight.w800)),
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE35D3F), foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17))),
        ),
      );
}
