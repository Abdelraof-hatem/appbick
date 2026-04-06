import 'package:hive/hive.dart';

part 'model.g.dart';

@HiveType(typeId: 0)
class Model extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int id;

  @HiveField(2)
  String type;

  @HiveField(3)
  int cost;

  @HiveField(4)
  String image;

  @HiveField(5)
  int quantity;

  Model({
    required this.name,
    required this.id,
    required this.type,
    required this.cost,
    required this.image,
    this.quantity = 1,
  });
}
