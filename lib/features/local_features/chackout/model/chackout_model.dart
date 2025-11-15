import 'package:sonare/features/local_features/cart/model/cart_model.dart';

class ChackoutModel {
  String orderID;
  String uid;
  String date;
  String name;
  double totalPrice;
  List<CartModel> items;
  String paymentMethod;
  int number;
  String address;
  String status;

  ChackoutModel(
      {required this.uid,
      required this.orderID,
      required this.date,
      required this.name,
      required this.totalPrice,
      required this.items,
      required this.address,
      required this.number,
      required this.status,
      required this.paymentMethod});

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
      'paymentMethod': paymentMethod,
    };
  }

  /// Create model from Map (Firebase snapshot)
  factory ChackoutModel.fromJson(Map<String, dynamic> map) {
    return ChackoutModel(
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
      paymentMethod: map['paymentMethod'] ?? '',
    );
  }
}
