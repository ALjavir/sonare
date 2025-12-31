import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sonare/feature/auth/widget/myDropDownButton.dart';
import 'package:sonare/feature/customer/widget/customerTexField.dart';
import 'package:sonare/global/model/customerModel.dart';
import 'package:sonare/style/icon.dart';

class Customerinfo extends StatefulWidget {
  final Customermodel customer;
  const Customerinfo({super.key, required this.customer});

  @override
  State<Customerinfo> createState() => _CustomertopWidgetState();
}

class _CustomertopWidgetState extends State<Customerinfo> {
  RxBool redonly = true.obs;
  String? emailErrorText;

  Color colorEmail = Colors.white30;

  String? phoneErrorText;
  Color colorphone = Colors.white30;

  String? addErrorText;
  Color coloradd = Colors.white30;

  String? selectedDivision;

  TextEditingController textContEmail = TextEditingController();

  TextEditingController textContPhone = TextEditingController();
  TextEditingController textContAddress = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        Customertexfield(
          textController: textContEmail,
          hintText: widget.customer.email,
          errorText: emailErrorText,
          validateFields: () {
            setState(() {
              if (!RegExp(
                r'^[^@]+@[^@]+\.[^@]+',
              ).hasMatch(textContEmail.text)) {
                emailErrorText =
                    '*Ignore if u want to keep same email else set new one';
                colorEmail = Colors.red;
                textContEmail.text = widget.customer.email;
                textContEmail.selection = TextSelection.fromPosition(
                  TextPosition(offset: textContEmail.text.length),
                );
              } else {
                emailErrorText = null;
                colorEmail = Colors.white;
              }
            });
          },
          maxline: 1,
          color: colorEmail,
          icon: IconStyle.emailIcon(),
          activate: redonly.value,
        ),
        Customertexfield(
          activate: redonly.value,
          textController: textContPhone,
          hintText: widget.customer.phone.toString(),
          errorText: phoneErrorText,
          validateFields: () {
            setState(() {
              if (textContPhone.text.trim().length < 10) {
                phoneErrorText =
                    '*Ignore if u want to keep same numbe else set new one.';
                colorphone = Colors.red;
                textContPhone.text = widget.customer.phone.toString();

                textContPhone.selection = TextSelection.fromPosition(
                  TextPosition(offset: textContPhone.text.length),
                );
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
        Customertexfield(
          activate: redonly.value,
          textController: textContAddress,
          hintText: widget.customer.address,
          errorText: addErrorText,
          validateFields: () {
            setState(() {
              if (textContAddress.text.trim().length < 10) {
                addErrorText =
                    '*Ignore if u want to keep same address else set new one.';

                textContAddress.text = widget.customer.address.toString();
                coloradd = Colors.red;

                textContAddress.selection = TextSelection.fromPosition(
                  TextPosition(offset: textContAddress.text.length),
                );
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
          color: Colors.black,
          initialValue: selectedDivision,
          onChanged: (value) {
            setState(() {
              selectedDivision = value;
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
          child: Container(
            color: Colors.transparent,
            width: double.infinity,
            child: TextButton(
              onPressed: () {
                if (redonly.value = false) {}
                redonly.value = false;
              },
              child: Obx(
                () => Text(
                  redonly == false ? "Confirm" : "Edit",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.rosarivo(
                    textStyle: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
              style: TextButton.styleFrom(
                backgroundColor: Color(0xff0000ff),
                textStyle: const TextStyle(fontSize: 20),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
