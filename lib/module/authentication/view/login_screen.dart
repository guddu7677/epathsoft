import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_images.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:epathosoft/module/authentication/view/register_screen.dart';
import 'package:epathosoft/module/authentication/widgets/login_textfield.dart';
import 'package:epathosoft/module/home_screen/view/main_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    mobileController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MainScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFEAF3FF),
              Color(0xFFFFFFFF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 60),

                Image.asset(
                  AppImages.scopImg,
                  height: 160,
                ),

                const SizedBox(height: 10),

                Image.asset(
                  AppImages.primaryLogo,
                  height: 80,
                ),

                const SizedBox(height: 40),

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 12,
                        offset: Offset(0, 6),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      LoginTextfield(
                        controller: mobileController,
                        textHint: "Enter your mobile number",
                        labelText: "Mobile Number",
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 14),

                      LoginTextfield(
                        controller: passwordController,
                        textHint: "Enter your password",
                        labelText: "Password",
                        isPassword: true,
                      ),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            "Forgot Password?",
                            style: AppTextstyle.boldblack14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A73E8), 
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 4,
                    ),
                    child: Text(
                      "Login",
                      style: AppTextstyle.white700f16,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don’t have an account? ",
                      style: AppTextstyle.black14,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RegisterScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: AppTextstyle.red16SemiBold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Column(
                  children: [
                    Text(
                      "By logging in or signing up, you agree to the",
                      style: AppTextstyle.black500s12,
                    ),
                    Text(
                      "Terms & Conditions",
                      style: AppTextstyle.semiblack14,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
