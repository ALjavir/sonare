// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sonare/feature/auth/page/signIn_page.dart';
import 'package:sonare/feature/auth/page/singUp_page.dart';
import 'package:sonare/feature/home/page/homePage.dart';
import 'package:sonare/global/conroller/productDataFachingGetX.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class SpleshS extends StatefulWidget {
  const SpleshS({Key? key}) : super(key: key);

  @override
  State<SpleshS> createState() => _SpleshSState();
}

class _SpleshSState extends State<SpleshS> {
  //Productdatafachinggetx pdfgx = Productdatafachinggetx();
  final pdfgx = Get.put(Productdatafachinggetx());

  late User? currentUser = FirebaseAuth.instance.currentUser;
  bool showButton = true;

  @override
  void initState() {
    super.initState();
    _checkUserStatus();
  }

  Future<void> _checkUserStatus() async {
    if (currentUser != null) {
      final doc = await FirebaseFirestore.instance
          .collection('customers')
          .doc(currentUser!.uid)
          .get();

      if (doc.exists) {
        setState(() => showButton = false);

        Timer(const Duration(seconds: 3), () async {
          await pdfgx.callfetchAllIemData();
          //await pdfgx.fetchAllIemData("iemPath");
          //await pdfgx.fetchAllIemData("potableDacPath");
          //await pdfgx.fetchAllIemData("HeadphonePath");

          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Homepage()),
            );
          }
        });
      } else {
        await currentUser!.delete();
        // await FirebaseAuth.instance.signOut();
      }
    }
    ;
  }

  @override
  Widget build(BuildContext context) {
    //final User? currentUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("lib/assets/images/s1.jpg"),
            fit: BoxFit.cover,
            opacity: 1,
          ),
        ),
        foregroundDecoration: BoxDecoration(),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black26,
            image: DecorationImage(
              image: AssetImage("lib/assets/images/bg (2).gif"),
              opacity: 0.2,
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  alignment: Alignment.center,
                  child: Container(
                    width: double.infinity,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'S',
                            style: GoogleFonts.rougeScript(
                              textStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 80,
                                shadows: [
                                  Shadow(blurRadius: 20, color: Colors.white),
                                ],
                              ),
                            ),
                          ),
                          TextSpan(
                            text: 'onaré',
                            style: GoogleFonts.rougeScript(
                              textStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                shadows: [
                                  Shadow(blurRadius: 10, color: Colors.white),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              showButton == true
                  ? Column(
                      spacing: 10,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            Get.to(() => SingupPage());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white10,
                            foregroundColor: Colors.white,
                            surfaceTintColor: Colors.red,
                            padding: EdgeInsets.all(10),
                            fixedSize: Size(250, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                              side: BorderSide(color: Colors.transparent),
                            ),
                          ),
                          label: Text(
                            'Sign Up',
                            style: Fontstyle.ssFront(
                              18,
                              2.0,
                            ), // Your custom font style
                          ),
                          icon: Image.asset(
                            IconStyle.rightIcon(),
                            scale: 16,
                            color: Colors.white,
                          ),
                          iconAlignment: IconAlignment.end,
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            Get.to(() => SigninPage());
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
                            style: Fontstyle.ssFront(
                              18,
                              2.0,
                            ), // Your custom font style
                          ),
                          icon: Image.asset(
                            IconStyle.rightIcon(),
                            scale: 16,
                            color: Colors.white,
                          ),
                          iconAlignment: IconAlignment.end,
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
              Container(
                padding: EdgeInsets.only(top: 25),
                child: Text(
                  "Your Ultimate Destination for Highend Audio",
                  style: Fontstyle.txtfieldFront(16, Colors.white),
                ),
              ),
              Container(
                padding: EdgeInsets.only(bottom: 30),
                child: Text(
                  "Discover, Compare, and Find Your Perfect Sound Companion",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.quicksand(
                    textStyle: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
