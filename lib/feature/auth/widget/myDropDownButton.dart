// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class Mydropdownbutton extends StatefulWidget {
  final Function(String?) onChanged;
  final String? initialValue;
  final Color color;
  Mydropdownbutton({
    super.key,
    required this.onChanged,
    this.initialValue,
    required this.color,
  });

  @override
  State<Mydropdownbutton> createState() => _MydropdownbuttonState();
}

class _MydropdownbuttonState extends State<Mydropdownbutton> {
  final List<String> items = [
    'Barisal',
    'Chattogram',
    'Dhaka',
    'Khulna',
    'Mymensingh',
    'Rajshahi',
    'Rangpur',
    'Sylhet',
  ];

  String? selectedValu;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(fit: BoxFit.fill, IconStyle.divisionIcon(), scale: 12),
        SizedBox(width: 15),
        DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            iconStyleData: IconStyleData(
              iconEnabledColor: widget.color,
              icon: Icon(Icons.arrow_forward_ios_sharp),
            ),
            isExpanded: true,
            hint: Text(
              'Select division',
              style: Fontstyle.txtfieldFront(18, widget.color),
            ),
            items: items
                .map(
                  (item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      style: Fontstyle.txtfieldFront(22, widget.color),
                    ),
                  ),
                )
                .toList(),
            value: selectedValu,
            onChanged: (value) {
              setState(() {
                selectedValu = value;
              });

              widget.onChanged(value);
            },
            dropdownStyleData: DropdownStyleData(
              maxHeight: 300,
              width: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.white,
              ),
            ),
            buttonStyleData: ButtonStyleData(
              height: 40,
              width: 140,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.black)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
