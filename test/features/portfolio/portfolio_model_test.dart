import 'dart:convert';
import 'dart:io';

import 'package:esraa_portfolio/features/portfolio/data/models/portfolio_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late PortfolioModel portfolio;

  setUpAll(() {
    final raw = File('assets/data/portfolio.json').readAsStringSync();
    portfolio = PortfolioModel.fromJson(json.decode(raw) as Map<String, dynamic>);
  });

  group('portfolio.json parsing', () {
    test('contains the 8 cards and 4 stats', () {
      expect(portfolio.projects.length, 8);
      expect(portfolio.stats.length, 4);
    });

    test('every project screenshot exists on disk', () {
      for (final project in portfolio.projects) {
        for (final image in project.images) {
          expect(File(image).existsSync(), isTrue, reason: image);
        }
      }
    });

    test('localised getters switch language', () {
      final alfa = portfolio.projectById('alfacare')!;
      expect(alfa.title('en'), 'AlfaCare');
      expect(alfa.title('ar'), isNot(alfa.title('en')));
    });

    test('only the "more" card is of kind more', () {
      expect(portfolio.projects.where((p) => p.isMore).length, 1);
    });
  });
}
