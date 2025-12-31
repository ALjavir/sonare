import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:sonare/feature/auth/controller/auth_controller.dart';
import 'package:sonare/feature/auth/widget/myDropDownButton.dart';
import 'package:sonare/feature/auth/widget/textField.dart';
import 'package:sonare/global/model/customerModel.dart';
import 'package:sonare/global/widget/errors/Widget_Snakbar.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class SingupPage extends StatefulWidget {
  const SingupPage({super.key});

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  //Color complitedColor = Colors.white30;

  String? nameErrorText;
  Color colorName = Colors.white30;

  String? emailErrorText;
  Color colorEmail = Colors.white30;

  String? passErrorText;
  Color colorpass = Colors.white30;

  String? phoneErrorText;
  Color colorphone = Colors.white30;

  String? addErrorText;
  Color coloradd = Colors.white30;

  String? selectedDivision;
  TextEditingController textContName = TextEditingController();
  TextEditingController textContEmail = TextEditingController();
  TextEditingController textContPass = TextEditingController();
  TextEditingController textContPhone = TextEditingController();
  TextEditingController textContAddress = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      foregroundDecoration: BoxDecoration(),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("lib/assets/images/sinUp1.gif"),
          opacity: 0.8,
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
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: Column(
              spacing: 70,
              children: [
                Column(
                  spacing: 14,
                  children: [
                    Text('Sign Up', style: Fontstyle.ssFront(22, 8.0)),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 10, 8, 20),
                      child: Text(
                        "Your backstage pass to premium sound. Where passion meets perfection in sound",
                        style: Fontstyle.txtfieldFront(15, Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    CustomTextField(
                      textController: textContName,
                      hintText: 'Enter your  Name',
                      errorText: nameErrorText,
                      validateFields: () {
                        setState(() {
                          if (textContName.text.trim().length < 5) {
                            nameErrorText = '*Name is required';
                            colorName = Colors.red;
                          } else {
                            nameErrorText = null;
                            colorName = Colors.white;
                          }
                        });
                      },
                      maxline: 1,
                      color: colorName,
                      icon: IconStyle.nameIcon(),
                    ),
                    CustomTextField(
                      textController: textContEmail,
                      hintText: 'Enter your  Email',
                      errorText: emailErrorText,
                      validateFields: () {
                        setState(() {
                          if (!RegExp(
                            r'^[^@]+@[^@]+\.[^@]+',
                          ).hasMatch(textContEmail.text)) {
                            emailErrorText = '*Email is required';
                            colorEmail = Colors.red;
                          } else {
                            emailErrorText = null;
                            colorEmail = Colors.white;
                          }
                        });
                      },
                      maxline: 1,
                      color: colorEmail,
                      icon: IconStyle.emailIcon(),
                    ),
                    CustomTextField(
                      textController: textContPass,
                      hintText: 'Enter a Password',
                      errorText: passErrorText,
                      validateFields: () {
                        setState(() {
                          if (textContPass.text.trim().length < 5) {
                            passErrorText =
                                '*Password length must be grater then 8 needed';
                            colorpass = Colors.red;
                          } else {
                            passErrorText = null;
                            colorpass = Colors.white;
                          }
                        });
                      },
                      maxline: 1,
                      color: colorpass,
                      icon: IconStyle.passwordIcon(),
                    ),
                    CustomTextField(
                      textController: textContPhone,
                      hintText: 'Enter your  phonenumber',
                      errorText: phoneErrorText,
                      validateFields: () {
                        setState(() {
                          if (textContPhone.text.trim().length < 11) {
                            phoneErrorText = '*phonenumber is required';
                            colorphone = Colors.red;
                          } else {
                            phoneErrorText = null;
                            colorphone = Colors.white;
                          }
                        });
                      },
                      maxline: 1,
                      color: colorphone,
                      icon: IconStyle.phoneIcon(),
                    ),
                    CustomTextField(
                      textController: textContAddress,
                      hintText: 'Enter your  Address',
                      errorText: addErrorText,
                      validateFields: () {
                        setState(() {
                          if (textContAddress.text.trim().length < 10) {
                            addErrorText = '*Address is required';
                            coloradd = Colors.red;
                          } else {
                            addErrorText = null;
                            coloradd = Colors.white;
                          }
                        });
                      },
                      maxline: 2,
                      color: coloradd,
                      icon: IconStyle.addressIcon(),
                    ),
                    SizedBox(height: 5),
                    Mydropdownbutton(
                      initialValue: selectedDivision,
                      onChanged: (value) {
                        setState(() {
                          selectedDivision = value;
                        });
                      },
                      color: Colors.white,
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    final authCont = Get.put(AuthController());

                    if (colorName != Colors.red &&
                        colorEmail != Colors.red &&
                        coloradd != Colors.red &&
                        colorpass != Colors.red &&
                        colorphone != Colors.red &&
                        selectedDivision != null) {
                      final customer = Customermodel(
                        name: textContName.text.trim(),
                        email: textContEmail.text.trim(),
                        password: textContPass.text.trim(),
                        division: selectedDivision!,
                        address: textContAddress.text.trim(),
                        phone: int.tryParse(textContPhone.text.trim()) ?? 0,
                        uid: '',
                      );
                      await authCont.signUp(customer, context);
                    } else {
                      showMySnackBar(
                        context,
                        title: 'Error',
                        subtitle: "Please, fill up the form",
                        iconName: IconStyle.worningIcon(),
                        color1: Colors.red,
                        color2: Colors.white,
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
                    'Create Accounts',
                    style: Fontstyle.ssFront(18, 2.0),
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
