class RegisterRequestModel {
  final String fullName;
  final String email;
  final String password;
  final int age;
  final String gender;

  RegisterRequestModel({
    required this.fullName,
    required this.email,
    required this.password,
    required this.age,
    required this.gender,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'password': password,
      'age': age,
      'gender': gender,
    };
  }
}
