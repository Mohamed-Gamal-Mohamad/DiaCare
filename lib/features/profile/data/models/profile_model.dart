class ProfileModel {
  final String fullName;
  final String email;
  final int age;
  final String gender;

  ProfileModel({
    required this.fullName,
    required this.email,
    required this.age,
    required this.gender,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    // Handle both flat and nested { "data": {...} } responses
    final data = (json['data'] is Map<String, dynamic>)
        ? json['data'] as Map<String, dynamic>
        : json;
    return ProfileModel(
      fullName: data['fullName'] as String? ?? '',
      email: data['email'] as String? ?? '',
      age: (data['age'] as num?)?.toInt() ?? 0,
      gender: data['gender'] as String? ?? '',
    );
  }
}
