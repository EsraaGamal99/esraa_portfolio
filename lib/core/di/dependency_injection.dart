import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:esraa_portfolio/features/portfolio/data/data_sources/portfolio_local_data_source.dart';
import 'package:esraa_portfolio/features/portfolio/data/repositories/portfolio_repository.dart';

final sl = GetIt.instance;

Future<void> setUp({required SharedPreferences sharedPreferences}) async {
  // Registering SharedPreferences
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Registering PortfolioLocalDataSource
  sl.registerLazySingleton<PortfolioLocalDataSource>(
    () => PortfolioLocalDataSource(),
  );

  // Registering PortfolioRepository
  sl.registerLazySingleton<PortfolioRepository>(
    () => PortfolioRepository(localDataSource: sl()),
  );
}
