import 'package:flutter_test/flutter_test.dart';
import 'package:sump_pump_calculator/calculator.dart';
import 'package:sump_pump_calculator/main.dart';

void main() {
  test('computes TDH, GPH with 25% margin, and battery runtime', () {
    final r = calculateSumpPump(inflowGpm: 30, verticalLiftFt: 10, horizontalRunFt: 20, elbows90: 2, batteryAh: 100);
    expect(r.totalDynamicHeadFt, 14.0);
    expect(r.requiredGph, 2250);
    expect(r.recommendedHp, contains('1/2 HP'));
    expect(r.batteryRuntimeHours, greaterThan(10));
  });

  testWidgets('renders sump calculator and handles preset tap', (tester) async {
    await tester.pumpWidget(const SumpPumpApp());
    expect(find.text('Sump Pump Capacity Calculator'), findsOneWidget);
    await tester.tap(find.text('High Water Table'));
    await tester.pump();
    expect(find.textContaining('3/4 HP'), findsOneWidget);
  });
}
