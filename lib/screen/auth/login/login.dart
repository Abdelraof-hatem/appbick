import 'package:appbick/screen/auth/login/cubit/cubit/login_cubit.dart';
import 'package:appbick/screen/auth/login/sign_In.dart';
import 'package:appbick/screen/auth/login_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/route_manager.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> _key = GlobalKey<FormState>();
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        backgroundColor: const Color(0xff252D3C),
        body: Form(
          key: _key,
          child: BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              return SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 30),
                          Text(
                            "Hello Welcome Back",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 30),
                          Image.asset("assets/image/icon.png", width: 150),
                          SizedBox(height: 20),
                          TextFormField(
                            style: TextStyle(color: Colors.white, fontSize: 25),
                            controller: emailController,
                            decoration: InputDecoration(
                              errorBorder: UnderlineInputBorder(),
                              hintText: "Email..",
                              hintStyle: TextStyle(
                                color: Colors.white38,
                                fontSize: 27,
                              ),
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                size: 34,
                                color: Colors.white38,
                              ),
                            ),
                            validator: (value) => value!.contains("@gmail.com")
                                ? null
                                : "Email Not Valid",
                          ),
                          SizedBox(height: 50),
                          BlocBuilder<LoginCubit, LoginState>(
                            builder: (context, state) {
                              return TextFormField(
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                ),
                                controller: passwordController,
                                obscureText: context.watch<LoginCubit>().isSee,
                                decoration: InputDecoration(
                                  errorBorder: UnderlineInputBorder(),
                                  hintText: "Password..",
                                  hintStyle: TextStyle(
                                    color: Colors.white38,
                                    fontSize: 27,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.lock_outline_rounded,
                                    size: 34,
                                    color: Colors.white38,
                                  ),
                                  suffixIcon: GestureDetector(
                                    onTap: () =>
                                        context.read<LoginCubit>()..isSeee(),
                                    child: Icon(
                                      context.watch<LoginCubit>().isSee
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      size: 35,
                                      color: Colors.white38,
                                    ),
                                  ),
                                ),
                                validator: (value) =>
                                    value != null && value.length >= 6
                                    ? null
                                    : "Password must be at least 6 characters",
                              );
                            },
                          ),
                          SizedBox(height: 20),
                          GestureDetector(
                            onTap: () => context.read<LoginCubit>().login(
                              LoginModel(
                                gmail: emailController.text,
                                name: "",
                                password: passwordController.text,
                              ),
                            ),
                            child: Container(
                              width: double.infinity,
                              height: 65,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                color: Colors.white.withOpacity(0.6),
                              ),
                              child: Center(
                                child: state is LoginLoading
                                    ? Center(child: CircularProgressIndicator())
                                    : Text(
                                        "LogIn",
                                        style: TextStyle(
                                          fontSize: 29,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => Get.offAll(() => SignIn()),
                              child: Text(
                                "Sign In ??",
                                style: TextStyle(
                                  fontSize: 23,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),

                          Divider(height: 1),
                          SizedBox(height: 20),
                          GestureDetector(
                            onTap: () =>
                                context.read<LoginCubit>().signWithGoogle(),
                            child: Container(
                              width: double.infinity,
                              height: 65,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                color: Colors.white.withOpacity(0.6),
                              ),
                              child: Center(
                                child: state is LoginWithGoogleLoading
                                    ? Center(child: CircularProgressIndicator())
                                    : Text(
                                        "Sign In with Google",
                                        style: TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
