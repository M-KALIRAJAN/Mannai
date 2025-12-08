class IndividualModel {
  String? name;
  String? mobile;
  String? email;
  String? gender;
  String? password;

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "mobile": mobile,
      "email": email,
      "gender": gender,
      "password": password,
    };
  }
}

