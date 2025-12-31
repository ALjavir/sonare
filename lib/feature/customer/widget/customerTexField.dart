// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:sonare/style/font.dart';

class Customertexfield extends StatefulWidget {
  final bool activate;
  final TextEditingController textController;
  final String hintText;
  String? errorText;
  Color color;
  String icon;
  int maxline;

  final Function() validateFields;
  Customertexfield({
    super.key,
    required this.textController,
    required this.hintText,
    required this.validateFields,
    required this.errorText,
    required this.icon,
    required this.maxline,
    required this.color,
    required this.activate,
  });

  @override
  State<Customertexfield> createState() => _CustomertexfieldState();
}

class _CustomertexfieldState extends State<Customertexfield> {
  final FocusNode nameFocusNode = FocusNode();
  @override
  void initState() {
    super.initState();
    nameFocusNode.addListener(() {
      if (!nameFocusNode.hasFocus && widget.activate == false) {
        widget.validateFields();

        //   print("This is printtttttting");
      }
    });
  }

  Widget build(BuildContext context) {
    Color color = widget.color;
    if (widget.activate == false) {
      color = Colors.black45;
    } else {
      color = Colors.black;
    }
    return TextField(
      textAlign: TextAlign.justify,

      controller: widget.textController,
      cursorColor: Colors.black,
      focusNode: nameFocusNode,
      //style: const TextStyle(color: Colors.white),
      style: Fontstyle.txtfieldFront(22, Colors.black),
      maxLines: null,
      readOnly: widget.activate,
      //enabled: widget.activate,
      enabled: true,

      decoration: InputDecoration(
        icon: Image.asset(
          //color: widget.color,
          widget.icon,
          fit: BoxFit.fill,
          scale: 12,
        ),
        errorMaxLines: 2,
        errorText: widget.errorText,
        errorStyle: TextStyle(
          color: Colors.red,
          fontSize: 14,
          overflow: TextOverflow.clip,
        ),

        // iconColor: Colors.black,
        hintText: widget.hintText,
        hintStyle: TextStyle(color: color, fontSize: 22),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black12),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            //  color: color,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
      ),
    );
  }
}
