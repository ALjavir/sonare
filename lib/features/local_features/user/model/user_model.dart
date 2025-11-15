class UserModel {
  String uid;
  String email;
  String password;
  String name;
  String division;
  String address;
  int phone;

  UserModel({
    required this.uid,
    required this.email,
    required this.password,
    required this.name,
    required this.division,
    required this.address,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> data) => UserModel(
        uid: data['uid'] ?? '',
        email: data['email'] ?? '',
        password: '',
        name: data['name'] ?? '',
        division: data['division'] ?? '',
        address: data['address'] ?? '',
        phone: data['phone'] is int
            ? data['phone']
            : int.tryParse('${data['phone']}') ?? 0,
      );
}
