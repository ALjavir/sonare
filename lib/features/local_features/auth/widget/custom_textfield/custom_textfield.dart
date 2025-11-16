import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';

class CustomTextfield extends StatefulWidget {
  final TextEditingController textController;
  final String hintText;
  String? errorText;
  Color color;
  String icon;
  int maxline;

  final Function() validateFields;

  CustomTextfield({
    super.key,
    required this.textController,
    required this.hintText,
    required this.validateFields,
    required this.errorText,
    required this.icon,
    required this.maxline,
    required this.color,
  });

  @override
  State<CustomTextfield> createState() => _TextFieldState();
}

class _TextFieldState extends State<CustomTextfield> {
  final FocusNode nameFocusNode = FocusNode();
  @override
  void initState() {
    super.initState();
    nameFocusNode.addListener(() {
      if (!nameFocusNode.hasFocus) {
        widget.validateFields();
        //print("This is printtttttting");
      }
    });
  }

  // void dispose() {
  //   widget.errorText == Null;
  //   widget.textController.dispose();
  //   nameFocusNode.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return TextField(
      textAlign: TextAlign.justify,

      controller: widget.textController,
      cursorColor: Colors.white,
      focusNode: nameFocusNode,
      //style: const TextStyle(color: Colors.white),
      style: Fontstyle.txtfieldFront(18, Colors.white),
      maxLines: widget.maxline,

      decoration: InputDecoration(
        icon: Image.asset(
          //color: widget.color,
          widget.icon,
          fit: BoxFit.fill,
          scale: 12,
        ),
        errorText: widget.errorText,
        errorStyle: TextStyle(color: Colors.red, fontSize: 14),
        iconColor: Colors.white30,
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Colors.white70, fontSize: 15),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white30),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white, width: 2),
        ),
        contentPadding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
      ),
    );
  }
}
