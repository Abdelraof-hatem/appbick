import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/screen/Home_Screen/model.dart';
import 'package:appbick/screen/history/model/history_model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'basket_state.dart';

class BasketCubit extends Cubit<BasketState> {
  BasketCubit() : super(BasketInitial());

  List<Model> get _basketItems => HiveHelper.cars;

  bool isInBasket(Model item) {
    return _basketItems.any((e) => e.id == item.id);
  }

  void increment(int index) {
    int newQty = _basketItems[index].quantity + 1;
    HiveHelper.updateQTY(index, newQty);
    emit(BasketSuccess(basketItem: List.from(_basketItems)));
  }

  void decrement(int index) {
    if (_basketItems[index].quantity > 0) {
      int newQty = _basketItems[index].quantity - 1;
      HiveHelper.updateQTY(index, newQty);
      emit(BasketSuccess(basketItem: List.from(_basketItems)));
    }
  }

  void fitchData() async {
    emit(BasketLoading());
    try {
      emit(BasketSuccess(basketItem: List<Model>.from(HiveHelper.cars)));
    } catch (e) {
      print(e);
    }
  }

  void checkOut(HistoryModel item) {
    HiveHelper.addHistory(item);
  }

  void remoded(Model item) {
    HiveHelper.addCar(item);
    emit(BasketSuccess(basketItem: List<Model>.from(HiveHelper.cars)));
  }
}
