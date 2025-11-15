import 'package:sonare/features/local_features/cart/model/cart_model.dart';

class Ordermodel {
  String orderID;
  String uid;
  String date;
  String name;
  double totalPrice;
  List<CartModel> items;

  int number;
  String address;
  String status;

  Ordermodel({
    required this.uid,
    required this.orderID,
    required this.date,
    required this.name,
    required this.totalPrice,
    required this.items,
    required this.address,
    required this.number,
    required this.status,
  });

  /// Convert model to Map for Firebase
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'orderID': orderID,
      'date': date,
      'name': name,
      'totalPrice': totalPrice,
      'items': items.map((item) => item.toJson()).toList(),
      'number': number,
      'address': address,
      'status': status,
    };
  }

  /// Create model from Map (Firebase snapshot)
  factory Ordermodel.fromJson(Map<String, dynamic> map) {
    return Ordermodel(
      uid: map['uid'] ?? '',
      orderID: map['orderID'] ?? '',
      date: map['date'] ?? '',
      name: map['name'] ?? '',
      totalPrice: map['totalPrice'] ?? 0,
      items: (map['items'] as List<dynamic>)
          .map((item) => CartModel.fromJson(item))
          .toList(),
      number: map['number'] ?? 0,
      address: map['address'] ?? '',
      status: map['status'] ?? '',
    );
  }
}
