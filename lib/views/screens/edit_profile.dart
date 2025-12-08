import 'package:flutter/material.dart';
import 'package:mannai_user_app/widgets/app_back.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppCircleIconButton(
                  icon: Icons.arrow_back,
                  onPressed: () {
                    // () => Navigator.pop(context);
                    // context.pop();
                  },
                ),
                Text(
                  "Profile Details",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(""),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
