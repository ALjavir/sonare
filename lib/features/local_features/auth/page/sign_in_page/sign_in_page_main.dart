import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/features/golobal_features/widget/error/error_snackbar.dart';
import 'package:sonare/features/local_features/auth/controller/signin_controller/signin_controller.dart';
import 'package:sonare/features/local_features/auth/model/signin_model/signin_model.dart';
import 'package:sonare/features/local_features/auth/widget/custom_textfield/custom_textfield.dart';
import 'package:sonare/features/local_features/auth/widget/top_header/signin_to_header.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class SignInPageMain extends StatefulWidget {
  final RoutesController routesController;
  const SignInPageMain({super.key, required this.routesController});

  @override
  State<SignInPageMain> createState() => _SignInPageMainState();
}

class _SignInPageMainState extends State<SignInPageMain> {
  String? emailErrorText;
  Color colorEmail = Colors.white;

  String? passErrorText;
  Color colorpass = Colors.white;

  TextEditingController textContEmail = TextEditingController();
  TextEditingController textContPass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      foregroundDecoration: BoxDecoration(),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("lib/assets/images/sinUp1.gif"),
          opacity: 1,
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.black26,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Image.asset(
              IconStyle.backIcon(),
              scale: 10,
              color: Colors.white,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SigninToHeader(),
              CustomTextfield(
                textController: textContEmail,
                hintText: 'Enter your  Email',
                errorText: emailErrorText,
                validateFields: () {
                  setState(() {
                    if (textContEmail.text.isEmpty) {
                      colorEmail = Colors.red;
                    }
                  });
                },
                maxline: 1,
                color: colorEmail,
                icon: IconStyle.emailIcon(),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 15, 0, 80),
                child: CustomTextfield(
                  textController: textContPass,
                  hintText: 'Enter a Password',
                  errorText: passErrorText,
                  validateFields: () {
                    setState(() {
                      if (textContPass.text.isEmpty) {
                        colorpass = Colors.red;
                      }
                    });
                  },
                  maxline: 1,
                  color: colorpass,
                  icon: IconStyle.passwordIcon(),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  final signinController = Get.put(SigninController());

                  if (textContEmail.text.isEmpty || textContPass.text.isEmpty) {
                    errorSnackBar(
                      context,
                      title: 'Error',
                      subtitle: "Please fill up the form",
                      iconName: IconStyle.worningIcon(),
                      color1: Colors.red,
                      color2: Colors.white,
                    );
                    return;
                  } else {
                    await signinController.signIn(
                      SigninModel(
                        password: textContPass.text.trim(),
                        email: textContEmail.text.trim(),
                      ),
                      context,
                      widget.routesController,
                    );
                    // await signinController.signIn(

                    //   //textContEmail.text.trim(),
                    //  // textContPass.text.trim(),
                    //  // context,
                    // );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.all(10),
                  fixedSize: Size(250, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(width: 1, color: Colors.white30),
                  ),
                ),
                label: Text(
                  'Confrim',
                  style: Fontstyle.ssFront(18, 2.0), // Your custom font style
                ),
                icon: Image.asset(
                  IconStyle.rightIcon(),
                  scale: 16,
                  color: Colors.white,
                ),
                iconAlignment: IconAlignment.end,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
