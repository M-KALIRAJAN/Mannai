import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mannai_user_app/constants/app_consts.dart';
import 'package:mannai_user_app/widgets/app_back.dart';

class Accountcreated extends StatefulWidget {
  const Accountcreated({super.key});

  @override
  State<Accountcreated> createState() => _AccountcreatedState();
}

class _AccountcreatedState extends State<Accountcreated> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/accountcreated.png",
                height: 190,
                width: 190,
              ),
              Text(
                "Account Created",
                style: TextStyle(
                  fontSize: AppFontSizes.large,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Successfully!",
                style: TextStyle(
                  fontSize: AppFontSizes.large,
                  fontWeight: FontWeight.w700,
                  color: AppColors.btn_primery,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "Welcome to Nadi Bahrain Services. You can now\nsign in to your new account.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.borderGrey,
                  fontSize: AppFontSizes.small,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
