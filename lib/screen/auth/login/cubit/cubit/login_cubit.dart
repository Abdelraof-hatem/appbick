import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/screen/Home_Screen/homeScreen.dart';
import 'package:appbick/screen/auth/login/login.dart';
import 'package:appbick/screen/auth/login_model.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get_x/route_manager.dart';
import 'package:google_sign_in/google_sign_in.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  bool isSee = true;
  void login(LoginModel login) async {
    emit(LoginLoading());
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: login.gmail.trim(),
        password: login.password.trim(),
      );

      await HiveHelper.saveLogin(login);

      emit(LoginSuccess());

      Get.offAll(() => const Homescreen());

      Get.snackbar(
        "Success",
        "Login successful",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } on FirebaseAuthException catch (e) {
      emit(LoginError());

      String message = "An error occurred";
      if (e.code == 'user-not-found') {
        message = "No user found for that email";
      } else if (e.code == 'wrong-password') {
        message = "Wrong password";
      } else if (e.code == 'invalid-email') {
        message = "The email address is badly formatted";
      } else if (e.code == 'user-disabled') {
        message = "This user has been disabled";
      }

      Get.snackbar(
        "Error",
        message,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (e) {
      emit(LoginError());
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red);
    }
  }

  void signIn(LoginModel login) async {
    emit(LoginLoading());

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: login.gmail.trim(),
        password: login.password.trim(),
      );

      await HiveHelper.saveLogin(login);

      emit(LoginSuccess());

      Get.off(() => Homescreen());

      Get.snackbar(
        "Success",
        "Account created successfully",
        backgroundColor: Colors.green,
      );
    } on FirebaseAuthException catch (e) {
      emit(LoginError());

      if (e.code == 'email-already-in-use') {
        Get.snackbar(
          "Error",
          "The email is already registered",
          backgroundColor: Colors.red,
        );
      } else if (e.code == 'weak-password') {
        Get.snackbar(
          "Error",
          "Password is too weak",
          backgroundColor: Colors.red,
        );
      } else if (e.code == 'invalid-email') {
        Get.snackbar(
          "Error",
          "Invalid email address",
          backgroundColor: Colors.red,
        );
      } else {
        Get.snackbar(
          "Error",
          e.message ?? "Something went wrong",
          backgroundColor: Colors.red,
        );
      }
    }
  }

  final GoogleSignIn googleSignIn = GoogleSignIn.standard();

  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  Future<void> signWithGoogle() async {
    emit(LoginWithGoogleLoading());

    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        emit(LoginInitial());
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      await firebaseAuth.signInWithCredential(credential);

      await HiveHelper.saveLogin(
        LoginModel(
          gmail: googleUser.email,
          name: googleUser.displayName ?? "",
          password: "",
        ),
      );

      if (googleAuth.idToken != null) {
        HiveHelper.addToken(googleAuth.idToken!);
      }

      emit(LoginWithGoogleSuccess());

      Get.offAll(() => Homescreen());

      Get.snackbar(
        "Success",
        "Account logged in successfully",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.top,
      );
    } catch (e) {
      emit(LoginWithGoogleError());
      Get.snackbar(
        "Error",
        "فشل تسجيل الدخول، حاول مرة أخرى",
        backgroundColor: Colors.red,
      );
    }
  }

  void logout() async {
    await FirebaseAuth.instance.signOut();
    await googleSignIn.disconnect();
    await googleSignIn.signOut();
    await HiveHelper.logOut();
    Get.offAll(() => Login());
  }

  bool isSeee() {
    emit(LoginSuccess());
    return isSee = !isSee;
  }
}
