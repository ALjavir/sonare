import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/auth/controller/auth_controller.dart';
import 'package:sonare/feature/auth/widget/textField.dart';
import 'package:sonare/global/widget/errors/Widget_Snakbar.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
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
              scale: 16,
              color: Colors.white,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Sign In', style: Fontstyle.ssFront(22, 8.0)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 10, 8, 80),
                  child: Text(
                    "Good to see you again. Welcome back to the fun side",
                    style: Fontstyle.txtfieldFront(15, Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
                CustomTextField(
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
                  child: CustomTextField(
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
                    final authCont = Get.put(AuthController());

                    if (textContEmail.text.isEmpty ||
                        textContPass.text.isEmpty) {
                      showMySnackBar(
                        context,
                        title: 'Error',
                        subtitle: "Please fill up the form",
                        iconName: IconStyle.worningIcon(),
                        color1: Colors.red,
                        color2: Colors.white,
                      );
                      return;
                    } else {
                      await authCont.signIn(
                        textContEmail.text.trim(),
                        textContPass.text.trim(),
                        context,
                      );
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
                    'Sign In',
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
      ),
    );
  }
}
