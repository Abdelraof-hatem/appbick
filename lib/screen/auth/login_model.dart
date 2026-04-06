import 'package:hive/hive.dart';
part 'login_model.g.dart';

@HiveType(typeId: 1)
class LoginModel {
  @HiveField(0)
  final String name;
  @HiveField(1)
  final String gmail;
  @HiveField(2)
  final String password;
  LoginModel({required this.gmail, required this.name, required this.password});
  Map<String, dynamic> toMap() {
    return {'gmail': gmail, 'password': password};
  }

  factory LoginModel.fromMap(Map<String, dynamic> map) {
    return LoginModel(gmail: map['gmail'], password: map['password'], name: "");
  }
}
