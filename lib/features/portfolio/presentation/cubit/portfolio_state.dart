part of 'portfolio_cubit.dart';

abstract class PortfolioState {}

class PortfolioInitial extends PortfolioState {}

class PortfolioLoading extends PortfolioState {}

class PortfolioSuccess extends PortfolioState {
  final PortfolioModel portfolio;

  PortfolioSuccess({required this.portfolio});
}

class PortfolioError extends PortfolioState {
  final String message;

  PortfolioError({required this.message});
}
