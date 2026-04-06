import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/screen/Home_Screen/model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());
  void fitchData() async {
    emit(FavoriteLoading());
    try {
      emit(FavoriteSuccess(favoriteItem: List.from(HiveHelper.favorites)));
    } catch (e) {
      emit(FavoriteError());
      print(e);
    }
  }

  void addFavorite(Model item) {
    HiveHelper.addFavorite(item);
    HiveHelper.getFavorites();
    emit(FavoriteSuccess(favoriteItem: List.from(HiveHelper.favorites)));
  }

  bool isSelected(Model item) {
    return HiveHelper.isFavorite(item);
  }
}
