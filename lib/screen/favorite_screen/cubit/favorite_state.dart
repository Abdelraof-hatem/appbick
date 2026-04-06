part of 'favorite_cubit.dart';

@immutable
sealed class FavoriteState {}

final class FavoriteInitial extends FavoriteState {}

final class FavoriteSuccess extends FavoriteState {
  FavoriteSuccess({required this.favoriteItem});
  final List<Model> favoriteItem;
}

final class FavoriteLoading extends FavoriteState {}

final class FavoriteError extends FavoriteState {}
