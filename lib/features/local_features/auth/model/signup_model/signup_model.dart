class SignupModel {
  String? uid;
  String email;
  String password;
  String name;
  String division;
  String address;
  int phone;

  SignupModel({
    this.uid,
    required this.email,
    required this.password,
    required this.name,
    required this.division,
    required this.address,
    required this.phone,
  });

  /// When saving to Firestore, skip the password
  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'name': name,
    'division': division,
    'address': address,
    'phone': phone,
  };

  factory SignupModel.fromJson(Map<String, dynamic> data) => SignupModel(
    uid: data['uid'],
    email: data['email'] ?? '',
    password: '',
    name: data['name'] ?? '',
    division: data['division'] ?? '',
    address: data['address'] ?? '',
    phone: data['phone'] is int
        ? data['phone']
        : int.tryParse('${data['phone']}') ?? 0,
  );

  SignupModel copyWith({
    String? uid,
    String? email,
    String? password,
    String? name,
    String? division,
    String? address,
    int? phone,
  }) {
    return SignupModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      division: division ?? this.division,
      address: address ?? this.address,
      phone: phone ?? this.phone,
    );
  }
}
