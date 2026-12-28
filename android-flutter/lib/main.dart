import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const SumpPumpApp());

class SumpPumpApp extends StatelessWidget {
  const SumpPumpApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sump Pump Capacity Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D9488)), useMaterial3: true),
      home: const SumpHome(),
    );
  }
}

class SumpHome extends StatefulWidget {
  const SumpHome({super.key});
  @override
  State<SumpHome> createState() => _SumpHomeState();
}

class _SumpHomeState extends State<SumpHome> {
  double inflow = 28, lift = 9, horiz = 25, batteryAh = 100;
  @override
  Widget build(BuildContext context) {
    final tdh = lift + (horiz / 10) * 0.4 + 1.5;
    final reqGph = (inflow * 60 * 1.25).ceil();
    final hp = (reqGph > 3800 || tdh > 16) ? '3/4 - 1 HP' : (reqGph > 2200 || tdh > 11) ? '1/2 HP' : '1/3 HP';
    final duty = min(0.95, max(0.15, (inflow * 60) / 1400));
    final hrs = ((batteryAh * 0.75) / 11) / duty;
    return Scaffold(
      appBar: AppBar(title: const Text('Sump Pump Capacity Calculator')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
          Text('$reqGph GPH Required', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          Text('TDH: ${tdh.toStringAsFixed(1)} ft  •  Tier: $hp  •  Backup: ${hrs.toStringAsFixed(1)} hrs'),
        ]))),
        Text('Storm Inflow: ${inflow.round()} GPM'),
        Slider(value: inflow, min: 4, max: 70, onChanged: (v) => setState(() => inflow = v)),
        Text('Vertical Lift: ${lift.round()} ft'),
        Slider(value: lift, min: 4, max: 24, onChanged: (v) => setState(() => lift = v)),
        Text('Battery Capacity: ${batteryAh.round()} Ah'),
        Slider(value: batteryAh, min: 40, max: 200, onChanged: (v) => setState(() => batteryAh = v)),
        const Text('General planning estimate only; not a substitute for an on-site professional inspection.', style: TextStyle(fontSize: 12, color: Colors.black54)),
      ]),
    );
  }
}
