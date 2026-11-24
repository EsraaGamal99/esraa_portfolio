import '../data_sources/portfolio_local_data_source.dart';
import '../models/portfolio_model.dart';

class PortfolioRepository {
  final PortfolioLocalDataSource localDataSource;

  PortfolioRepository({required this.localDataSource});

  Future<PortfolioModel> getPortfolio() {
    return localDataSource.getPortfolio();
  }
}
