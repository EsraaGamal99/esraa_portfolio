import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/portfolio_model.dart';
import '../../data/repositories/portfolio_repository.dart';

part 'portfolio_state.dart';

class PortfolioCubit extends Cubit<PortfolioState> {
  final PortfolioRepository portfolioRepo;

  PortfolioCubit({required this.portfolioRepo}) : super(PortfolioInitial());

  Future<void> getPortfolio() async {
    emit(PortfolioLoading());
    try {
      final portfolio = await portfolioRepo.getPortfolio();
      emit(PortfolioSuccess(portfolio: portfolio));
    } catch (e) {
      emit(PortfolioError(message: e.toString()));
    }
  }
}
