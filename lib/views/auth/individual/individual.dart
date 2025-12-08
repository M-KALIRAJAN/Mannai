import 'package:flutter/material.dart';
import 'package:mannai_user_app/constants/app_consts.dart';
import 'package:mannai_user_app/controllers/individual/individual_controller.dart';

import 'package:mannai_user_app/widgets/buttons/primary_button.dart';
import 'package:mannai_user_app/widgets/inputs/app_text_field.dart';

class IndividualSignupView extends StatefulWidget {
  final VoidCallback onNext;
  const IndividualSignupView({super.key, required this.onNext});

  @override
  State<IndividualSignupView> createState() => _IndividualSignupViewState();
}

class _IndividualSignupViewState extends State<IndividualSignupView> {
  final controller = IndividualController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      
      children: [
        const Text(
          "Individual Account",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            fontFamily: "poppins",
          ),
        ),
        const SizedBox(height: 20),

        AppTextField(
          controller: controller.name,
          label: "Enter Full Name*",
          validator: (_) => controller.validateName(),
        ),

        const SizedBox(height: 15),

        AppTextField(
          controller: controller.mobile,
          label: "Mobile Number*",
          validator: (_) => controller.validateMobile(),
        ),

        const SizedBox(height: 15),

        AppTextField(
          controller: controller.email,
          label: "Email Address*",
          validator: (_) => controller.validateEmail(),
        ),
 
        const SizedBox(height: 15),

        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: "Gender*",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: "Male", child: Text("Male")),
            DropdownMenuItem(value: "Female", child: Text("Female")),
            DropdownMenuItem(value: "Other", child: Text("Other")),
          ],
          onChanged: (value) {
            setState(() => controller.gender = value);
          },
          validator: (_) => controller.validateGender(),
        ),

        const SizedBox(height: 15),

        AppTextField(
          controller: controller.password,
          label: "Create Password*",
          isPassword: true,
          validator: (_) => controller.validatePassword(),
        ),

        const SizedBox(height: 15),

        AppTextField(
          controller: controller.confirmPassword,
          label: "Re-enter Password*",
          isPassword: true,
          validator: (_) => controller.validateConfirmPassword(),
        ),

        const SizedBox(height: 40),

        AppButton(
          text: "Sign Up",
          color: AppColors.btn_primery,
          width: double.infinity,
          onPressed: () {
            widget.onNext();
          },
        ),
      ],
    );
  }
}
