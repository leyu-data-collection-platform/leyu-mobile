import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:leyu_mobile/core/localization/localization_controller.dart';
import 'package:leyu_mobile/features/auth/presentation/pages/splash_screen_page.dart';

import 'package:leyu_mobile/main.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    dotenv.testLoad(fileInput: File('test/.env').readAsStringSync());
    Get.testMode = true;
    if (Get.isRegistered<LocalizationController>()) {
      Get.delete<LocalizationController>(force: true);
    }
    Get.put(LocalizationController());
  });

  testWidgets('MyApp shows the splash screen on startup', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.byType(SplashScreenPage), findsOneWidget);
    expect(find.byType(GetMaterialApp), findsOneWidget);
  });
}
