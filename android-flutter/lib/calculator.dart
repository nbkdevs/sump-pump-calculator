import 'dart:math';

class SumpPumpResult {
  const SumpPumpResult({
    required this.totalDynamicHeadFt,
    required this.requiredGph,
    required this.recommendedHp,
    required this.batteryRuntimeHours,
    required this.continuousBackupCycles,
    required this.notes,
  });

  final double totalDynamicHeadFt;
  final int requiredGph;
  final String recommendedHp;
  final double batteryRuntimeHours;
  final int continuousBackupCycles;
  final List<String> notes;
}

/// Calculates total dynamic head (vertical lift + horizontal friction + 90° elbow losses),
/// required GPH with a 25% storm safety margin, recommended horsepower tier, and
/// 12V deep-cycle battery backup runtime at 50% usable depth of discharge.
SumpPumpResult calculateSumpPump({
  required double inflowGpm,
  required double verticalLiftFt,
  required double horizontalRunFt,
  required int elbows90,
  required double batteryAh,
  double backupDrawAmps = 10.5,
  double dutyCycleRatio = 0.35,
}) {
  final gpm = inflowGpm.clamp(1.0, 120.0);
  final lift = verticalLiftFt.clamp(1.0, 40.0);
  final horiz = horizontalRunFt.clamp(0.0, 200.0);
  final elbows = elbows90.clamp(0, 12);
  final ah = batteryAh.clamp(20.0, 400.0);

  // Friction loss: ~1 ft head per 10 ft horizontal 1.5" PVC + ~1 ft per 90° elbow
  final tdh = double.parse((lift + (horiz / 10.0) + (elbows * 1.0)).toStringAsFixed(1));
  final reqGph = (gpm * 60.0 * 1.25).ceil();

  final hp = (reqGph <= 2200 && tdh <= 12)
      ? '1/3 HP Cast-Iron Submersible'
      : (reqGph <= 3400 && tdh <= 16)
          ? '1/2 HP Cast-Iron Submersible'
          : (reqGph <= 4800 && tdh <= 20)
              ? '3/4 HP Heavy-Duty Submersible'
              : '1 HP High-Head / Dual-Pump System';

  // Usable battery capacity ~50% DoD for lead-acid/AGM deep-cycle
  final usableAh = ah * 0.50;
  final avgAmps = max(1.0, backupDrawAmps * dutyCycleRatio);
  final runtimeHrs = double.parse((usableAh / avgAmps).toStringAsFixed(1));
  final cycles = (runtimeHrs * 6).round();

  final notes = <String>[
    'Select a pump whose performance curve meets or exceeds $reqGph GPH at $tdh ft of Total Dynamic Head.',
    'Install a silent check valve above the basin to prevent discharge backflow and short-cycling.',
    if (tdh >= 15) 'High head ($tdh ft): verify 1.5" or 2" schedule-40 PVC discharge to limit friction loss.',
    'Test primary float switch and 12V backup battery quarterly before spring and fall storm seasons.',
  ];

  return SumpPumpResult(
    totalDynamicHeadFt: tdh,
    requiredGph: reqGph,
    recommendedHp: hp,
    batteryRuntimeHours: runtimeHrs,
    continuousBackupCycles: cycles,
    notes: notes,
  );
}
