class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String city;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: '${map['name']['firstname']} ${map['name']['lastname']}',
      email: map['email'],
      phone: map['phone'],
      city: map['address']['city'],
    );
  }
}