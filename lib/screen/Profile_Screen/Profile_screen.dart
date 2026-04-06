import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/screen/auth/login/login.dart';
import 'package:appbick/screen/widget/close.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get_x/route_manager.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

bool see = false;

class _ProfileScreenState extends State<ProfileScreen> {
  final personalInfo = HiveHelper.loginModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff252D3C),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  close(context, "Profile"),

                  IconButton(
                    onPressed: () async {
                      await FirebaseAuth.instance.signOut();
                      await HiveHelper.logOut();
                      HiveHelper.deleteAll();
                      Get.offAll(() => Login());
                      setState(() {
                        see = false;
                      });
                    },
                    icon: Icon(
                      Icons.power_settings_new_rounded,
                      size: 42,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 25),
              ClipOval(
                child: Material(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 14, right: 9, left: 9),
                    child: Image.asset(
                      "assets/image/profile.png",
                      height: 200,
                      width: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 50),
              info(Icons.person, personalInfo!.name),
              SizedBox(height: 20),
              info(Icons.email_rounded, personalInfo!.gmail),

              SizedBox(height: 20),
              info(
                Icons.password_outlined,
                personalInfo!.password,
                isPassword: true,
                onTap: () => setState(() {
                  see = !see;
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget info(
  IconData icon,
  String info, {
  bool isPassword = false,
  VoidCallback? onTap,
}) {
  return info.isNotEmpty
      ? Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xff159292),
            borderRadius: BorderRadius.circular(19),
          ),
          height: 70,
          width: double.infinity,
          child: Row(
            children: [
              Icon(icon, size: 38, color: Colors.white),
              const SizedBox(width: 15),

              /// النص
              Expanded(
                child: Text(
                  isPassword
                      ? (see ? info : _encryptPassword(info.length))
                      : info,
                  style: const TextStyle(fontSize: 32, color: Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              /// زرار العين
              if (isPassword)
                IconButton(
                  onPressed: onTap,
                  icon: Icon(
                    see ? Icons.visibility_off : Icons.visibility,
                    color: Colors.white,
                    size: 38,
                  ),
                ),
            ],
          ),
        )
      : SizedBox.shrink();
}

String _encryptPassword(int length) {
  return List.filled(length, "*").join();
}
