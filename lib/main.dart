import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/firebase_options.dart';
import 'package:appbick/screen/Home_Screen/cubit/home_cubit.dart';
import 'package:appbick/screen/Home_Screen/homeScreen.dart';
import 'package:appbick/screen/Info_Screen/cubit/info_cubit.dart';
import 'package:appbick/screen/auth/login/login.dart';
import 'package:appbick/screen/basket_screen/cubit/basket_cubit.dart';
import 'package:appbick/screen/favorite_screen/cubit/favorite_cubit.dart';
import 'package:appbick/screen/history/view_model/cubit/history_cubit.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_x/get_navigation/src/root/get_material_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveHelper.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(DevicePreview(builder: (context) => MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final login = HiveHelper.loginModel;

    return MultiBlocProvider(
      providers: [
        BlocProvider<InfoCubit>(create: (_) => InfoCubit()),
        BlocProvider<FavoriteCubit>(create: (_) => FavoriteCubit()),
        BlocProvider<BasketCubit>(create: (_) => BasketCubit()),
        BlocProvider<HistoryCubit>(create: (_) => HistoryCubit()),
        BlocProvider<HomeCubit>(create: (_) => HomeCubit()..fitchData()),
      ],
      child: GetMaterialApp(
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue),
        home:
            (login == null ||
                (HiveHelper.tokenId ?? "").isEmpty ||
                login.gmail.isEmpty)
            ? Login()
            : Homescreen(),
      ),
    );
  }
}
