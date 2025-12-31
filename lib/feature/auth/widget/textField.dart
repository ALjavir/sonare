// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:sonare/style/font.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController textController;
  final String hintText;
  String? errorText;
  Color color;
  String icon;
  int maxline;

  final Function() validateFields;

  CustomTextField({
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
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  final FocusNode nameFocusNode = FocusNode();
  @override
  void initState() {
    super.initState();
    nameFocusNode.addListener(() {
      if (!nameFocusNode.hasFocus) {
        widget.validateFields();
        print("This is printtttttting");
      }
    });
  }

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
