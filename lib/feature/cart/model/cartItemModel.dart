class CartItemModel {
  String abalityStatus;
  final String productPath;
  final String name;
  final String image;
  final String brandName;
  int selectedquantity;
  int originalquantity;
  int originalPrice;
  int discountPrice;
  int selectedPrice;
  final List<String> selectedItemtypeString;
  final String type;

  CartItemModel({
    required this.abalityStatus,
    required this.productPath,
    required this.name,
    required this.image,
    required this.brandName,
    required this.originalquantity,
    required this.selectedquantity,
    required this.originalPrice,
    required this.discountPrice,
    required this.selectedPrice,
    required this.type,
    required this.selectedItemtypeString,
  });
  factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(
        abalityStatus: json['abalityStatus'],
        productPath: json['productPath'],
        name: json['name'],
        image: json['image'],
        brandName: json['brandName'],
        originalquantity: json['originalquantity'],
        selectedquantity: json['selectedquantity'],
        originalPrice: json['originalPrice'],
        discountPrice: json['discountPrice'],
        selectedPrice: json['selectedPrice'],
        type: json['type'],
        selectedItemtypeString:
            List<String>.from(json['selectedItemtypeString']),
      );

  Map<String, dynamic> toJson() => {
        'abalityStatus': abalityStatus,
        'productPath': productPath,
        'name': name,
        'image': image,
        'brandName': brandName,
        'originalquantity': originalquantity,
        'selectedquantity': selectedquantity,
        'originalPrice': originalPrice,
        'discountPrice': discountPrice,
        'selectedPrice': selectedPrice,
        'type': type,
        'selectedItemtypeString': selectedItemtypeString,
      };

  @override
  bool operator ==(Object other) {
    return other is CartItemModel &&
        other.name == name &&
        other.type == type &&
        other.productPath == productPath;
  }

  @override
  int get hashCode => name.hashCode ^ type.hashCode ^ productPath.hashCode;
}
