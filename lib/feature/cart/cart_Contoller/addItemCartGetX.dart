import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/instance_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sonare/feature/cart/model/cartItemModel.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/global/conroller/productDataFachingGetX.dart';
import 'package:sonare/global/widget/errors/Widget_Snakbar.dart';
import 'package:sonare/style/icon.dart';

class Additemcartgetx extends GetxController {
  CartItemModel selectedItem = CartItemModel(
    name: '',
    image: '',
    brandName: '',
    originalquantity: 0,
    selectedquantity: 0,
    originalPrice: 0,
    discountPrice: 0,
    selectedPrice: 0,
    type: '',
    selectedItemtypeString: [],
    productPath: '',
    abalityStatus: '',
  );

  RxList<CartItemModel> cartItems = <CartItemModel>[].obs;

  final box = GetStorage();
  @override
  void onInit() {
    super.onInit();
    // Load saved items when controller starts
    List? savedItems = box.read('cartItems');

    if (savedItems != null) {
      cartItems.value = savedItems
          .map((e) => CartItemModel.fromJson(e))
          .toList();
    }
  }

  void saveCartItems() {
    box.write('cartItems', cartItems.map((e) => e.toJson()).toList());
    // print("Saved Items: ");
    // cartItems.forEach(
    //     (e) => print("${e.name} - ${e.type} - ${e.selectedItemtypeString}"));
    cartItems.refresh();
  }

  void removeCartItem(String itemName, String itemType) {
    print('Removing item: $itemName of type $itemType');
    cartItems.removeWhere(
      (item) => item.name == itemName && item.type == itemType,
    );
    saveCartItems();
  }

  updateItem(String name, int price, int quantity, String itemType) {
    for (var i in cartItems) {
      if (i.name == name && i.type == itemType) {
        i.selectedquantity = quantity;
        i.selectedPrice = price;
        saveCartItems();
        cartItems.refresh();
      }
      // print(
      //     'Name: ${i.name}, Qty: ${i.selectedquantity}, Price: ${i.selectedPrice}');
    }
  }

  itemAddCartFun(CartItemModel selectedItem, BuildContext context) {
    final item = CartItemModel(
      productPath: selectedItem.productPath,
      name: selectedItem.name,
      image: selectedItem.image,
      brandName: selectedItem.brandName,
      originalquantity: selectedItem.originalquantity,
      selectedquantity: selectedItem.selectedquantity,
      originalPrice: selectedItem.originalPrice,
      discountPrice: selectedItem.discountPrice,
      selectedPrice: selectedItem.selectedPrice,
      type: selectedItem.type,
      selectedItemtypeString: List<String>.from(
        selectedItem.selectedItemtypeString,
      ),
      abalityStatus: selectedItem.abalityStatus,
    );

    // Block sold out products
    if (item.originalquantity <= 0) {
      showMySnackBar(
        context,
        title: 'Sorry',
        subtitle: "Product is Sold Out",
        iconName: IconStyle.worningIcon(),
        color1: Colors.red,
        color2: Colors.white,
      );
      return;
    }

    // Check if the exact product with same type exists
    bool isDuplicate = cartItems.any(
      (i) =>
          i.name == item.name &&
          i.type == item.type &&
          i.productPath == item.productPath,
    );

    // If it's not a duplicate, add it
    if (!isDuplicate) {
      cartItems.add(item);
      showMySnackBar(
        context,
        title: 'Successful',
        subtitle: "Product is added to the cart",
        iconName: IconStyle.CartFullIcon(),
        color1: Colors.green,
        color2: Colors.white,
      );
    } else {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text("Product is already added to the cart")),
      showMySnackBar(
        context,
        title: 'Successful',
        subtitle: "Product is already added to the cart",
        iconName: IconStyle.CartFullIcon(),
        color1: Colors.green,
        color2: Colors.white,
      );
    }

    saveCartItems();
  }

  /////////////////////////////////////UPDATE QUANTITY//////////////////////////////////////////
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> updateStockInDatabase({
    required String productPath,
    required String name,
    required String itemTypeKey, // The map key (e.g., 'Small', 'Blue', etc.)
    required List<dynamic>
    oldTypeList, // The current list containing price and quantity
    required int newQuantity,
  }) async {
    try {
      // 1. Define the exact document reference
      final docRef = _firestore.collection(productPath).doc(name);

      List<dynamic> updatedTypeList = List.from(oldTypeList);

      // Safety check: ensure the list has at least one element before trying to access the last index
      if (updatedTypeList.isNotEmpty) {
        updatedTypeList[updatedTypeList.length - 1] = newQuantity;
      } else {
        // Handle the error if the list is unexpectedly empty
        print('Error: Type list for $name / $itemTypeKey is empty.');
        return;
      }
      String fieldToUpdate = 'types.$itemTypeKey';

      await docRef.update({fieldToUpdate: updatedTypeList});

      print('SUCCESS: Stock updated for $name ($itemTypeKey) to $newQuantity');
    } catch (e) {
      print('ERROR: Failed to update stock for $name: $e');
      // Consider using Get.snackbar for error feedback
    }
  }

  ///////////////////////////////////////////////////////////////////////////////////////////////////////
  final pdfgx = Get.put(Productdatafachinggetx());
  // List<CartItemModel> validProduct = [];
  // List<CartItemModel> inValidProduct = [];
  //RxList<CartItemModel> cartItemsChecked = <CartItemModel>[].obs;
  //RxBool isPlacingOrder = false.obs;
  placeTheOrder(bool quantityMode) async {
    //cartItemsChecked.clear(); // Clear old data

    for (var i in cartItems) {
      final fireBaseProductPath = await pdfgx.fetchAllIemData(
        i.productPath,
        'new to old',
      );
      bool matchFound = false;

      for (var j in fireBaseProductPath) {
        if (i.name == j.name) {
          matchFound = true;

          CartItemModel selectedItem = i;
          productModel fireBaseModel = j;

          for (var typeEntry in fireBaseModel.types!.entries) {
            if (typeEntry.key == selectedItem.type) {
              if (quantityMode == true) {
                int newQuantity = typeEntry.value.last - i.selectedquantity;
                if (newQuantity < 0) newQuantity = 0;

                // --- Call the Update Function ---
                await updateStockInDatabase(
                  productPath: selectedItem.productPath == 'iemPath'
                      ? 'IEM'
                      : selectedItem.productPath == 'HeadphonePath'
                      ? 'Headphone'
                      : 'potableDac',
                  name: j.name,
                  itemTypeKey: typeEntry.key,
                  oldTypeList: typeEntry.value,
                  newQuantity: newQuantity,
                  // print(
                  //     'Name: ${i.name}, Qty: ${selectedItem.selectedquantity}, - actual Q: ${typeEntry.value.last} = ${typeEntry.value.last - selectedItem.selectedquantity}'
                );
              } else if (quantityMode == false) {
                if (typeEntry.value.last >= selectedItem.selectedquantity) {
                  selectedItem.abalityStatus = 'ok';
                } else if (typeEntry.value.last <
                    selectedItem.selectedquantity) {
                  print(
                    'Name: ${i.name}, Qty: ${selectedItem.selectedquantity}, actual Q: ${typeEntry.value.last}',
                  );
                  selectedItem.abalityStatus = 'lowStock';
                  selectedItem.originalquantity = typeEntry.value.last;
                  selectedItem.selectedquantity = 1;
                  selectedItem.discountPrice == 0
                      ? selectedItem.selectedPrice = selectedItem.originalPrice
                      : selectedItem.selectedPrice = selectedItem.discountPrice;
                }
                if (typeEntry.value.last == 0) {
                  // print('Name: ${i.name} is sold out');
                  selectedItem.abalityStatus = 'soldOut';
                  selectedItem.originalquantity = 0;
                  selectedItem.selectedquantity = 0;
                  selectedItem.selectedPrice = 0;
                }

                bool alreadyExists = cartItems.any(
                  (e) =>
                      e.name == selectedItem.name &&
                      e.type == selectedItem.type,
                );

                if (!alreadyExists) cartItems.add(selectedItem);
              }
            }
          }
        }
      }

      if (!matchFound) {
        i.abalityStatus = 'notfound';
        cartItems.add(i);
      }
    }
  }
}
