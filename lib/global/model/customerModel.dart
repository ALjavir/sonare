// class Customermodel {
//   final String? uid;
//   final String email;
//   final String password;
//   final String name;
//   final String division;
//   int phone;
//   final String address;

//   Customermodel(
//       {required this.email,
//       this.uid,
//       required this.password,
//       required this.name,
//       required this.division,
//       required this.address,
//       required this.phone});

//   Map<String, dynamic> toJson() {
//     return {
//       "uid": uid,
//       'email': email,
//       //'password': password,
//       'Name': name,
//       'division': division,
//       'address': address,
//       'phone': phone,
//     };
//   }

//   factory Customermodel.fromMap(Map<String, dynamic> data) {
//     return Customermodel(
//       uid: data['uid'],
//       email: data['email'] ?? '',
//       password:'Fuck u sucker NO PASSWORD',
//       name: data['name'] ?? '',
//       division: data['division'] ?? '',
//       address: data['address'] ?? '',
//       phone: data['phone'] is int
//           ? data['phone']
//           : int.tryParse(data['phone'].toString()) ?? 0,
//     );
//   }

// }

class Customermodel {
  String? uid;
  String email;
  String password; // user provides, used only for Auth
  String name;
  String division;
  String address;
  int phone;

  Customermodel({
    this.uid,
    required this.email,
    required this.password, // store temporarily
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

  factory Customermodel.fromMap(Map<String, dynamic> data) => Customermodel(
        uid: data['uid'],
        email: data['email'] ?? '',
        password: '', // not stored in Firestore, so leave empty
        name: data['name'] ?? '',
        division: data['division'] ?? '',
        address: data['address'] ?? '',
        phone: data['phone'] is int
            ? data['phone']
            : int.tryParse('${data['phone']}') ?? 0,
      );

  Customermodel copyWith({
    String? uid,
    String? email,
    String? password,
    String? name,
    String? division,
    String? address,
    int? phone,
  }) {
    return Customermodel(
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
