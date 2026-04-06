import 'package:appbick/screen/Home_Screen/model.dart';
import 'package:appbick/screen/auth/login_model.dart';
import 'package:appbick/screen/history/model/history_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  static const String favoriteKey = "favoriteKey";
  static const String carKey = "carKey";
  static const String historyKey = "historyKey";
  static const String loginKey = "loginKey";
  static const String idToken = "idTokenKey";

  static final String _myBox = "mybox";

  static List<Model> favorites = [];
  static List<Model> cars = [];
  static List<HistoryModel> history = [];

  static late Box box;

  static LoginModel? loginModel;
  static String? tokenId;

  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(ModelAdapter());
    Hive.registerAdapter(LoginModelAdapter());
    Hive.registerAdapter(HistoryModelAdapter());

    box = await Hive.openBox(_myBox);

    await getCars();
    await getFavorites();
    loginModel = await getLogin();
    await getToken();
  }

  static void deleteAll() async {
    favorites = [];
    cars = [];
    history = [];
    await getCars();
    await getHistory();
    await getFavorites();
    box.clear();
  }

  static void deletCar() async {
    cars.clear();
    await getCars();
  }

  // LOGIN
  static Future<void> saveLogin(LoginModel login) async {
    await box.put(loginKey, login);
    loginModel = login;
  }

  static Future<void> addToken(String token) async {
    await box.put(idToken, token);
    await getToken();
  }

  static Future<void> getToken() async {
    tokenId = box.get(idToken);
  }

  static Future<void> logOut() async {
    await box.delete(loginKey);
    loginModel = null;
  }

  static Future<LoginModel?> getLogin() async {
    var data = box.get(loginKey);
    if (data != null) {
      return data;
    }
    return null;
  }

  // FAVORITES
  static Future<void> getFavorites() async {
    favorites = List<Model>.from(box.get(favoriteKey, defaultValue: <Model>[]));
  }

  static Future<void> addFavorite(Model item) async {
    if (favorites.any((e) => e.id == item.id)) {
      favorites.removeWhere((e) => e.id == item.id);
    } else {
      favorites.add(item);
    }
    await box.put(favoriteKey, favorites);
    await getFavorites();
  }

  static bool isFavorite(Model item) {
    return favorites.any((e) => e.id == item.id);
  }

  // CARS
  static Future<void> getCars() async {
    cars = List<Model>.from(box.get(carKey, defaultValue: <Model>[]));
  }

  static Future<void> addCar(Model item) async {
    if (cars.any((e) => e.id == item.id)) {
      cars.removeWhere((e) => e.id == item.id);
    } else {
      cars.add(item);
    }
    await box.put(carKey, cars);
    await getCars();
  }

  static bool isCar(Model item) {
    return cars.any((e) => e.id == item.id);
  }

  static void updateQTY(int index, int quantity) async {
    cars[index].quantity = quantity;
    await box.put(carKey, cars); // مهم نحفظ التحديث في الـ Hive Box
    await getCars(); // جلب البيانات بعد التحديث
  }

  ///history
  static Future<void> getHistory() async {
    history = List<HistoryModel>.from(
      box.get(historyKey, defaultValue: <HistoryModel>[]),
    );
  }

  static Future<void> addHistory(HistoryModel item) async {
    var current = List<HistoryModel>.from(
      box.get(historyKey, defaultValue: <HistoryModel>[]),
    );
    current.add(item);
    await box.put(historyKey, current);
    history = current;
  }
}
