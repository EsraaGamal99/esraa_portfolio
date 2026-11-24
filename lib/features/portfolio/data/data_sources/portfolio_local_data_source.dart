import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/portfolio_model.dart';

class PortfolioLocalDataSource {
  Future<PortfolioModel> getPortfolio() async {
    final jsonString = await rootBundle.loadString('assets/data/portfolio.json');
    final Map<String, dynamic> jsonData = json.decode(jsonString);
    return PortfolioModel.fromJson(jsonData);
  }
}
