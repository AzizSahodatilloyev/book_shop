import 'package:flutter/material.dart';
import 'package:project/core/assets/app_images.dart';
import 'package:project/core/routes/app_pages.dart';
import 'package:project/core/widgets/app_buttons.dart';

class NewPasswordCompletePage extends StatelessWidget {
  const NewPasswordCompletePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(image: AssetImage(AppImages.congratulations)),
              SizedBox(height: 40),
              Column(
                spacing: 8,
                children: [
                  Text(
                    'Password Changed!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey.shade900,
                    ),
                  ),
                  Text(
                    'Password changed successfully, you can login again with a new password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey.shade500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              SizedBox(height: 40),
              AuthButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppPages.logIn,
                    (route) => false,
                  );
                },
                title: 'Get Started',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
