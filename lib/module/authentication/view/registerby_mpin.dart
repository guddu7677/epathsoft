import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_images.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:epathosoft/core/widgets/customappbar.dart';
import 'package:epathosoft/module/authentication/view/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class RegisterbyMpin extends StatefulWidget {
  const RegisterbyMpin({super.key});

  @override
  State<RegisterbyMpin> createState() => _RegisterbyMpinState();
}

class _RegisterbyMpinState extends State<RegisterbyMpin> {
  final TextEditingController mpinController = TextEditingController();
  final TextEditingController confirmMpinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final basePinTheme = PinTheme(
      width: 52,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          )
        ],
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      appBar: Customappbar(title: "Create MPIN"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 10),

            Image.asset(
              AppImages.primaryLogo,
              height: 90,
            ),

            const SizedBox(height: 50),

            Text(
              "Enter 6 Digit MPIN",
              style: AppTextstyle.black18bold,
            ),

            const SizedBox(height: 18),

            Pinput(
              length: 6,
              controller: mpinController,
              obscureText: true,
              defaultPinTheme: basePinTheme,
              focusedPinTheme: basePinTheme.copyWith(
                decoration: basePinTheme.decoration!.copyWith(
                  border: Border.all(
                    color: const Color(0xFF1A73E8),
                    width: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 35),

            Text(
              "Confirm 6 Digit MPIN",
              style: AppTextstyle.black18bold,
            ),

            const SizedBox(height: 18),

            Pinput(
              length: 6,
              controller: confirmMpinController,
              obscureText: true,
              defaultPinTheme: basePinTheme,
              focusedPinTheme: basePinTheme.copyWith(
                decoration: basePinTheme.decoration!.copyWith(
                  border: Border.all(
                    color: const Color(0xFF1A73E8),
                    width: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 45),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A73E8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  elevation: 4,
                ),
                onPressed: () {
                  if (mpinController.text.length != 6 ||
                      confirmMpinController.text.length != 6) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter 6 digit MPIN"),
                      ),
                    );
                  } else if (mpinController.text !=
                      confirmMpinController.text) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("MPIN does not match")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: Colors.green,
                        content: Text("MPIN Created Successfully"),
                      ),
                    );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  }
                },
                child: const Text(
                  "VERIFY",
                  style: AppTextstyle.white700f16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
