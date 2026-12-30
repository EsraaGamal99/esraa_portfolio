import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:esraa_portfolio/app.dart';
import 'package:esraa_portfolio/core/constants/app_constants.dart';
import 'package:esraa_portfolio/core/cubit/locale/locale_cubit.dart';
import 'package:esraa_portfolio/core/di/dependency_injection.dart';
import 'package:esraa_portfolio/core/routing/app_router.dart';
import 'package:esraa_portfolio/core/utils/app_shared_preferences.dart';
import 'package:esraa_portfolio/core/widgets/phone_frame.dart';
import 'package:esraa_portfolio/features/portfolio/presentation/widgets/hero_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide setUp;
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    _serveFontsOffline();
    // Load every style up front, otherwise the first layout is measured with
    // the much wider default test font.
    await GoogleFonts.pendingFonts([
      for (final weight in FontWeight.values)
        for (final style in FontStyle.values) ...[
          GoogleFonts.poppins(fontWeight: weight, fontStyle: style),
          GoogleFonts.playfairDisplay(fontWeight: weight, fontStyle: style),
        ],
    ]);
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    await AppPreferences().init();
    await setUp(sharedPreferences: await SharedPreferences.getInstance());
  });

  tearDownAll(sl.reset);

  const sizes = {
    'mobile': Size(390, 844),
    'desktop': Size(1440, 900),
  };

  for (final MapEntry(key: device, value: size) in sizes.entries) {
    testWidgets('header renders without errors on $device', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);

      await _pumpApp(tester);

      final hero = find.byType(HeroSection);
      expect(hero, findsOneWidget);
      expect(
        find.descendant(of: hero, matching: find.text('Explore My Work')),
        findsOneWidget,
      );

      final phones =
          find.descendant(of: hero, matching: find.byType(PhoneFrame));
      expect(phones, findsNWidgets(3));
      for (var i = 0; i < 3; i++) {
        final rect = tester.getRect(phones.at(i));
        expect(rect.left, greaterThanOrEqualTo(0));
        expect(rect.right, lessThanOrEqualTo(size.width));
      }

      // Layout overflows are reported as exceptions.
      expect(tester.takeException(), isNull);
    });
  }
}

/// Starts the app with the same wrappers as `main.dart`.
Future<void> _pumpApp(WidgetTester tester) async {
  // Translations and portfolio.json are loaded with real async work.
  await tester.runAsync(() async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppConstants.supportedLocales,
        path: 'assets/lang',
        startLocale: const Locale('en'),
        fallbackLocale: const Locale('en'),
        child: BlocProvider(
          create: (_) => LocaleCubit(),
          child: EsraaPortfolio(appRouter: AppRouter()),
        ),
      ),
    );
    for (var i = 0; i < 100; i++) {
      if (find.byType(HeroSection).evaluate().isNotEmpty) break;
      await Future<void>.delayed(const Duration(milliseconds: 20));
      await tester.pump();
    }
  });
  await tester.pump(const Duration(seconds: 1));
}

/// google_fonts downloads fonts at runtime, which tests cannot do. It looks for
/// bundled fonts first, so list its files in the asset manifest and answer them
/// with the Roboto that ships with the Flutter SDK.
void _serveFontsOffline() {
  const fontDir = 'test_fonts/';
  const weights = [
    'Thin', 'ExtraLight', 'Light', 'Regular', 'Medium', //
    'SemiBold', 'Bold', 'ExtraBold', 'Black',
  ];
  final fontAssets = [
    for (final family in ['Poppins', 'PlayfairDisplay'])
      for (final weight in weights) ...[
        '$fontDir$family-$weight.ttf',
        '$fontDir$family-${weight == 'Regular' ? '' : weight}Italic.ttf',
      ],
  ];

  final assetsDir = Platform.environment['UNIT_TEST_ASSETS']!;
  final roboto = File('${Platform.environment['FLUTTER_ROOT']}'
      '/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf');
  const codec = StandardMessageCodec();

  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMessageHandler('flutter/assets', (message) async {
    final key =
        Uri.decodeFull(const StringCodec().decodeMessage(message) ?? '');
    if (key.startsWith(fontDir)) {
      return ByteData.sublistView(roboto.readAsBytesSync());
    }
    final file = File('$assetsDir/$key');
    if (!file.existsSync()) return null;
    final data = ByteData.sublistView(file.readAsBytesSync());
    if (key != 'AssetManifest.bin') return data;

    final manifest = codec.decodeMessage(data) as Map<Object?, Object?>;
    return codec.encodeMessage({
      ...manifest,
      for (final asset in fontAssets)
        asset: [
          {'asset': asset}
        ],
    });
  });
}
