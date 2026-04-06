import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/screen/history/model/history_model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(HistoryInitial());
  void fitchData() async {
    emit(HistoryLoading());
    try {
      await HiveHelper.getHistory(); // جلب البيانات من Hive
      emit(HistorySuccess(listData: HiveHelper.history));
    } catch (e) {
      emit(HistoryErorr());
    }
  }
}
