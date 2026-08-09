class UserModel {
  final String id;
  final String name;
  final String nip;
  final String position;
  final String email;
  final String phone;

  UserModel({
    required this.id,
    required this.name,
    required this.nip,
    required this.position,
    required this.email,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      nip: json['nip'] ?? '',
      position: json['position'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'nip': nip,
      'position': position,
      'email': email,
      'phone': phone,
    };
  }
}
