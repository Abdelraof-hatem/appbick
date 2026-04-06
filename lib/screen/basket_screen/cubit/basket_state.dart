part of 'basket_cubit.dart';

@immutable
sealed class BasketState {}

final class BasketInitial extends BasketState {}

final class BasketSuccess extends BasketState {
  BasketSuccess({required this.basketItem});
  final List<Model> basketItem;
}

final class BasketLoading extends BasketState {}

final class BasketError extends BasketState {}
