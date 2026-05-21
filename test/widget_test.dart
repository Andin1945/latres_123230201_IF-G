import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:harry_potter_getx_app/main.dart';
import 'package:harry_potter_getx_app/app/controllers/auth_controller.dart';
import 'package:harry_potter_getx_app/app/controllers/favorite_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});

    final tempDir = await Directory.systemTemp.createTemp('hive_test');
    Hive.init(tempDir.path);
    await Hive.openBox('favorite_spells');
  });

  setUp(() {
    Get.testMode = true;

    if (!Get.isRegistered<AuthController>()) {
      Get.put(AuthController(), permanent: true);
    }

    if (!Get.isRegistered<FavoriteController>()) {
      Get.put(FavoriteController(), permanent: true);
    }
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Login page smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const HarryPotterApp());
    await tester.pumpAndSettle();

    expect(find.text('Wizard Login'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Username: admin | Password: 12345'), findsOneWidget);
  });
}
