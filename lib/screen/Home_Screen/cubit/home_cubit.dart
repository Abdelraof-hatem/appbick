import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/screen/Home_Screen/model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  void fitchData() async {
    emit(HomeLoading());
    try {
      HiveHelper.getFavorites();

      emit(HomeSuccess());
    } catch (e) {
      emit(HomeError());
      print(e);
    }
  }

  void addFavorite(Model item) {
    HiveHelper.addFavorite(item);

    HiveHelper.getFavorites();
    emit(HomeSuccess());
  }

  bool isSelected(Model item) {
    return HiveHelper.isFavorite(item);
  }
}
