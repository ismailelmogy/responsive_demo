// Visual regression: renders the Category screen at the sizes that matter and
// compares against the PNGs in test/goldens/.
//
//   flutter test test/golden_test.dart                  # verify
//   flutter test --update-goldens test/golden_test.dart  # re-record
//
// Covers are network images, which never load under `flutter test`, so every
// cover renders as the offline title placeholder — that is expected here.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FontLoader;
import 'package:flutter_test/flutter_test.dart';

import 'package:responsive_demo/main.dart';

/// Real fonts from the Flutter SDK, otherwise every glyph renders as a box.
///
/// `flutter test` runs inside the SDK's own artifacts directory, so the font
/// folder is found by walking up from the test executable.
Future<void> loadFonts() async {
  Directory? dir;
  var probe = File(Platform.resolvedExecutable).parent;
  for (var i = 0; i < 8; i++) {
    final candidate = Directory('${probe.path}/material_fonts');
    if (candidate.existsSync()) {
      dir = candidate;
      break;
    }
    probe = probe.parent;
  }
  if (dir == null) {
    fail('Could not locate material_fonts near ${Platform.resolvedExecutable}');
  }

  final families = <String, List<String>>{
    'Roboto': ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf'],
    'MaterialIcons': ['MaterialIcons-Regular.otf'],
  };

  for (final entry in families.entries) {
    final loader = FontLoader(entry.key);
    for (final file in entry.value) {
      final font = File('${dir.path}/$file');
      if (font.existsSync()) {
        loader.addFont(Future.value(font.readAsBytesSync().buffer.asByteData()));
      }
    }
    await loader.load();
  }
}

void main() {
  setUpAll(loadFonts);

  const cases = <String, Size>{
    'phone_portrait': Size(393, 852),
    'phone_landscape': Size(852, 393),
    'small_phone': Size(320, 568),
    'tablet_portrait': Size(834, 1112),
    'desktop': Size(1440, 900),
  };

  for (final entry in cases.entries) {
    testWidgets('renders ${entry.key}', (tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = entry.value;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const BazarApp());
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(BazarApp),
        matchesGoldenFile('goldens/${entry.key}.png'),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
