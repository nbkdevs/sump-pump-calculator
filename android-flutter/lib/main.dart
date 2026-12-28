import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'calculator.dart';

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
  double _inflow = 25;
  double _lift = 9;
  double _horiz = 20;
  int _elbows = 2;
  double _batteryAh = 100;

  void _preset(double gpm, double lift, double horiz, int elb, double ah) {
    setState(() {
      _inflow = gpm;
      _lift = lift;
      _horiz = horiz;
      _elbows = elb;
      _batteryAh = ah;
    });
  }

  @override
  Widget build(BuildContext context) {
    final res = calculateSumpPump(
      inflowGpm: _inflow,
      verticalLiftFt: _lift,
      horizontalRunFt: _horiz,
      elbows90: _elbows,
      batteryAh: _batteryAh,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sump Pump Capacity Calculator'),
        backgroundColor: const Color(0xFF162C38),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(label: const Text('Light Seepage'), onPressed: () => _preset(15, 8, 12, 2, 75)),
              ActionChip(label: const Text('Heavy Storm'), onPressed: () => _preset(32, 10, 25, 3, 100)),
              ActionChip(label: const Text('High Water Table'), onPressed: () => _preset(50, 12, 35, 4, 150)),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            color: const Color(0xFFF0FDFA),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFF0D9488), width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(res.recommendedHp, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F766E))),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _m('Required GPH', '${res.requiredGph} GPH'),
                      _m('Total Head', '${res.totalDynamicHeadFt} ft'),
                      _m('Backup Runtime', '~${res.batteryRuntimeHours} hrs'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Basin & Discharge Parameters', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 8),
                  Text('Peak Inflow Rate: ${_inflow.round()} GPM'),
                  Slider(value: _inflow, min: 5, max: 80, divisions: 75, onChanged: (v) => setState(() => _inflow = v)),
                  Text('Vertical Lift: ${_lift.round()} ft'),
                  Slider(value: _lift, min: 4, max: 24, divisions: 20, onChanged: (v) => setState(() => _lift = v)),
                  Text('Horizontal Discharge Run: ${_horiz.round()} ft'),
                  Slider(value: _horiz, min: 0, max: 80, divisions: 40, onChanged: (v) => setState(() => _horiz = v)),
                  Text('90° Pipe Elbows: $_elbows'),
                  Slider(value: _elbows.toDouble(), min: 0, max: 8, divisions: 8, onChanged: (v) => setState(() => _elbows = v.round())),
                  Text('12V Backup Battery: ${_batteryAh.round()} Ah'),
                  Slider(value: _batteryAh, min: 40, max: 250, divisions: 21, onChanged: (v) => setState(() => _batteryAh = v)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Sizing Notes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 8),
                  for (final n in res.notes) Padding(padding: const EdgeInsets.only(bottom: 6), child: Text('• $n')),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: () {
                      final txt = 'Sump Sizing: ${res.requiredGph} GPH @ ${res.totalDynamicHeadFt} ft TDH | ${res.recommendedHp} | Backup: ~${res.batteryRuntimeHours} hrs';
                      Clipboard.setData(ClipboardData(text: txt));
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sizing summary copied')));
                    },
                    icon: const Icon(Icons.copy),
                    label: const Text('Copy Sizing Summary'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Informational sizing estimate only. Verify manufacturer pump curves and local plumbing code before installation.',
            style: TextStyle(fontSize: 11, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _m(String l, String v) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l, style: const TextStyle(fontSize: 11, color: Colors.black54)),
          Text(v, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        ],
      );
}
