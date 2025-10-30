import 'package:cifarx_task/main.dart' as app;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';


//cifarx_task % flutter drive --driver=test_driver/debug.dart --target=widget_test/widget_test.dart
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    // Disable Debug Banner
    WidgetsApp.debugAllowBannerOverride = false;
    binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  });
  group('My Cart', () {
    testWidgets('My Cart Test', (tester) async {
      await myCartTest(tester);
    });
  });
}

Future<void> myCartTest(WidgetTester tester) async {
  // Step 1: Start the app
  // await tester.pumpWidget(const MyApp());
  app.main();

  // Step 2: Let API + UI finish building
  await tester.pumpAndSettle(const Duration(seconds: 3));
  // await tester.pumpAndSettle();
  final myCartFinder = find.byKey(Key('my-cart'));
  // expect(myCartFinder, findsOneWidget);
  await tester.tap(myCartFinder.first);
  await Future.delayed(Duration(seconds: 3));
}
