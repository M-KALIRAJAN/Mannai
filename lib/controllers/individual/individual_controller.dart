import 'package:flutter/material.dart';
import 'package:mannai_user_app/models/individual/individual_model.dart';

class IndividualController {
  final model = IndividualModel();

  final TextEditingController name = TextEditingController();
  final TextEditingController mobile = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  String? gender;

  // VALIDATIONS
  String? validateName() => name.text.isEmpty ? "Name is required" : null;

  String? validateMobile() =>
      mobile.text.length < 8 ? "Enter valid mobile number" : null;

  String? validateEmail() =>
      !email.text.contains("@") ? "Enter valid email" : null;

  String? validatePassword() => password.text.length < 6
      ? "Password must be at least 6 characters"
      : null;

  String? validateConfirmPassword() =>
      confirmPassword.text != password.text ? "Passwords do not match" : null;

  String? validateGender() => gender == null ? "Please select gender" : null;

  // Assign to Model
  void saveToModel() {
    model.name = name.text;
    model.mobile = mobile.text;
    model.email = email.text;
    model.gender = gender;
    model.password = password.text;
  }
}
