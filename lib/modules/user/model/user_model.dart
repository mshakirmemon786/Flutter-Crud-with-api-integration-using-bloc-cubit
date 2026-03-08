class UserModel {
  final String? id;
  final String firstName;
  final String lastName;
  final String gender;
  final String country;
  final String username;
  final String password;

  UserModel({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.country,
    required this.username,
    required this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      firstName: json['col_1'] ?? '',
      lastName: json['col_2'] ?? '',
      gender: json['col_3'] ?? '',
      country: json['col_4'] ?? '',
      username: json['col_5'] ?? '',
      password: json['col_6'] ?? '',
    );
  }
}
