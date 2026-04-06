import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/screen/Home_Screen/model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'info_state.dart';

class InfoCubit extends Cubit<InfoState> {
  InfoCubit() : super(InfoInitial());

  void fitchData() async {
    emit(InfoLoading());
    try {
      emit(InfoSuccess());
    } catch (e) {
      emit(InfoErorr());
      print(e);
    }
  }

  void addFavorite(Model item) {
    HiveHelper.addFavorite(item);

    HiveHelper.getFavorites();
    emit(InfoSuccess());
  }

  bool isSelected(Model item) {
    return HiveHelper.isFavorite(item);
  }

  void addToCar(Model item) {
    HiveHelper.addCar(item);
    HiveHelper.getCars();
    emit(InfoSuccess());
  }

  bool isInCar(Model item) {
    return HiveHelper.isCar(item);
  }
}
