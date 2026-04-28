class LoginResponseModel {
  final String token;
  final String userName;
  final String role;
  final bool isAuthenticated;
  final DateTime? expirationDate;

  LoginResponseModel({
    required this.token,
    required this.userName,
    required this.role,
    required this.isAuthenticated,
    this.expirationDate,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    // API returns: { "isSuccess": true, "data": { "token": "...", ... } }
    final data = json['data'] as Map<String, dynamic>? ?? json;
    return LoginResponseModel(
      token: data['token'] as String? ?? '',
      userName: data['userName'] as String? ?? '',
      role: data['role'] as String? ?? '',
      isAuthenticated: data['isAuthenticated'] as bool? ?? false,
      expirationDate: data['expirationDate'] != null
          ? DateTime.tryParse(data['expirationDate'] as String)
          : null,
    );
  }
}
