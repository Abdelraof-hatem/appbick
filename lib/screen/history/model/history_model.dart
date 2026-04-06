import 'package:appbick/screen/Home_Screen/model.dart';
import 'package:hive/hive.dart';

part 'history_model.g.dart';

@HiveType(typeId: 3)
class HistoryModel {
  @HiveField(0)
  List<Model> listData;

  @HiveField(1)
  DateTime time;

  @HiveField(2)
  double totalPrice;
  HistoryModel({
    required this.listData,
    required this.time,
    required this.totalPrice,
  });
}
