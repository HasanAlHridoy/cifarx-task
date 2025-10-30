import 'dart:io';
import 'package:integration_test/integration_test_driver_extended.dart';

// Run with active emulator through
// flutter drive --driver=test_driver/debug.dart --target=integration_test/screenshot.dart
Future<void> main() async {
  await integrationDriver(
    onScreenshot:
        (String name, List<int> bytes, [Map<String, Object?>? args]) async {
          final File image = await File(
            'screenshots/debug/$name.png',
          ).create(recursive: true);
          image.writeAsBytesSync(bytes);
          return true;
        },
  );
}