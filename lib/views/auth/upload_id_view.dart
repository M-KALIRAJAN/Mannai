import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:go_router/go_router.dart';
import 'package:mannai_user_app/constants/app_consts.dart';
import 'package:mannai_user_app/routing/app_router.dart';
import 'package:mannai_user_app/widgets/app_back.dart';
import 'package:mannai_user_app/widgets/id_card.dart';

class UploadIdView extends StatefulWidget {
  const UploadIdView({super.key});

  @override
  State<UploadIdView> createState() => _UploadIdViewState();
}

class _UploadIdViewState extends State<UploadIdView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF3F3F3),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppCircleIconButton(
                      icon: Icons.arrow_back,
                      onPressed: () {},
                    ),
                    Text(
                      "Sign up",
                      style: TextStyle(
                        fontSize: AppFontSizes.medium,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    SizedBox(width: 40),
                  ],
                ),
                SizedBox(height: 15),
                Text(
                  "Upload ID Card",
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 23,
                  ),
                ),
                const SizedBox(height: 20),
                IdCardSection(
                  title: "Front Side of ID Card",
                  subtitle:
                      "Ensure your name, photo, and expiry date are clearly visible.",
                  onTakePhoto: () {
                    print("Take photo clicked");
                  },
                  onUploadGallery: () {
                    print("Upload gallery clicked");
                    context.push(RouteNames.Terms);
                  },
                ),
                const SizedBox(height: 20),
                IdCardSection(
                  title: "Front Side of ID Card",
                  subtitle:
                      "Ensure your name, photo, and expiry date are clearly visible.",
                  onTakePhoto: () {
                    print("Take photo clicked");
                  },
                  onUploadGallery: () {
                    print("Upload gallery clicked");
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
