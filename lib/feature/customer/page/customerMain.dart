import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:sonare/feature/customer/controller/user_info_controller.dart';
import 'package:sonare/feature/customer/page/customerBody.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class Customermain extends StatefulWidget {
  const Customermain({super.key});

  @override
  State<Customermain> createState() => _CustomermainState();
}

class _CustomermainState extends State<Customermain> {
  final userInfoController = Get.put(UserInfoController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Image.asset(IconStyle.backIcon(), scale: 16),
          onPressed: () async {
            Navigator.of(context).pop();
          },
        ),
        toolbarHeight: 50,
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'A',
                style: Fontstyle.thumbnile(28, Colors.black, FontWeight.bold),
              ),
              TextSpan(
                text: 'ccounts',
                style: Fontstyle.thumbnile(18, Colors.black, FontWeight.normal),
              ),
            ],
          ),
        ),
        actions: [],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Customerbody(customer: userInfoController.loadedUserInfo),
        ),
      ),
    );
  }
}
