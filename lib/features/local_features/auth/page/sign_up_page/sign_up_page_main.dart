import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/features/golobal_features/widget/error/error_snackbar.dart';
import 'package:sonare/features/local_features/auth/controller/signin_controller/signup_controller.dart';
import 'package:sonare/features/local_features/auth/model/signup_model/signup_model.dart';
import 'package:sonare/features/local_features/auth/widget/custom_backbutton.dart';
import 'package:sonare/features/local_features/auth/widget/custom_dropdownbutton.dart';
import 'package:sonare/features/local_features/auth/widget/custom_elavatedbutton.dart';
import 'package:sonare/features/local_features/auth/widget/custom_textfield.dart';
import 'package:sonare/features/local_features/auth/widget/header_text.dart';
import 'package:sonare/features/local_features/user/model/user_model.dart';
import 'package:sonare/theme/style/icon.dart';

class SignUpPageMain extends StatefulWidget {
  const SignUpPageMain({super.key});

  @override
  State<SignUpPageMain> createState() => _SignUpPageMainState();
}

class _SignUpPageMainState extends State<SignUpPageMain> {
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

        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  spacing: 14,
                  children: [
                    CustomBackbutton(),
                    Center(
                      child: HeaderText(
                        title: 'Your backstage pass to premium sound',
                        subtitle: 'Where passion meets perfection in sound',
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 50, 0, 50),

                      child: Column(
                        spacing: 20,
                        children: [
                          CustomTextfield(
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
                          CustomTextfield(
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
                          CustomTextfield(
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
                          CustomTextfield(
                            textController: textContPhone,
                            hintText: 'Enter your  phonenumber',
                            errorText: phoneErrorText,
                            validateFields: () {
                              setState(() {
                                if (textContPhone.text.trim().length < 13) {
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
                          CustomTextfield(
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
                          CustomDropdownbutton(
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
                    ),
                  ],
                ),
                Center(
                  child: CustomElevatedButton(
                    onPressed: () async {
                      final signupController = Get.put(SignupController());

                      if (colorName != Colors.red &&
                          colorEmail != Colors.red &&
                          coloradd != Colors.red &&
                          colorpass != Colors.red &&
                          colorphone != Colors.red &&
                          selectedDivision != null) {
                        final user = SignupModel(
                          name: textContName.text.trim(),
                          email: textContEmail.text.trim(),
                          password: textContPass.text.trim(),
                          division: selectedDivision!,
                          address: textContAddress.text.trim(),
                          phone: int.tryParse(textContPhone.text.trim()) ?? 0,
                          uid: '',
                        );
                        await signupController.signUp(user, context);
                      } else {
                        errorSnackBar(
                          context,
                          title: 'Error',
                          subtitle: "Please, fill up the form",
                          iconName: IconStyle.worningIcon(),
                          color1: Colors.red,
                          color2: Colors.white,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
