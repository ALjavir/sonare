import 'package:get/get.dart';
import 'package:sonare/features/local_features/auth/page/sign_in_page/sign_in_page_main.dart';
import 'package:sonare/features/local_features/auth/page/sign_up_page/sign_up_page_main.dart';
import 'package:sonare/features/local_features/home/page/home_page_main.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';
import 'package:sonare/features/local_features/products/page/product_page_body.dart';
import 'package:sonare/features/local_features/splashScreen/page/splashs_main_page.dart';

class RoutesController extends GetxController {
  void splashS() {
    Get.to(() => SplashsMainPage());
  }

  void home() {
    Get.to(() => HomePageMain());
  }

  void signup() {
    Get.to(() => SignUpPageMain());
  }

  void signin(RoutesController routesController) {
    Get.to(() => SignInPageMain(routesController: routesController));
  }

  void product(ProductModel productModel, String productPath) {
    Get.to(
      () =>
          ProductPageBody(productPath: productPath, productModel: productModel),
    );
  }

  // Get.to(() => CartpageMain(
  //                         cartItemsChecked: bcagx.cartItems,
  //                       ));
}
