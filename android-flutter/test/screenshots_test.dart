// Renders phone-size screenshots of the app for store listings (no emulator on the build box).
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sump_pump_calculator/main.dart';

Future<void> loadFonts() async {
  final dir = '/home/box/sdk/flutter/bin/cache/artifacts/material_fonts';
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      final bytes = File('$dir/$f').readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(Uint8List.fromList(bytes).buffer)));
    }
    await loader.load();
  }
  await load('Roboto', ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf', 'Roboto-Black.ttf']);
  await load('MaterialIcons', ['MaterialIcons-Regular.otf']);
}

Future<void> phone(WidgetTester t, Widget app) async {
  t.view.physicalSize = const Size(1080, 1920);
  t.view.devicePixelRatio = 2.625;
  await t.pumpWidget(const SizedBox());
  await t.pumpWidget(RepaintBoundary(key: const Key('shot'), child: app));
  await t.pumpAndSettle();
}


void main() {
  setUpAll(loadFonts);
  testWidgets('screens', (t) async {
    addTearDown(t.view.reset);
    await phone(t, const SumpPumpApp());
    await expectLater(find.byKey(const Key('shot')), matchesGoldenFile('shots/phone-1-default.png'));

    await t.tap(find.text('Heavy Storm'));
    await t.pumpAndSettle();
    await expectLater(find.byKey(const Key('shot')), matchesGoldenFile('shots/phone-2-heavy-storm.png'));

    await t.tap(find.text('High Water Table'));
    await t.pumpAndSettle();
    await expectLater(find.byKey(const Key('shot')), matchesGoldenFile('shots/phone-3-high-water-table.png'));

    await t.drag(find.byType(ListView).first, const Offset(0, -2500));
    await t.pumpAndSettle();
    await expectLater(find.byKey(const Key('shot')), matchesGoldenFile('shots/phone-4-sizing-notes.png'));
  });
}
