import 'package:flutter/material.dart';

class Secrchwidget {
  final searchTxt = TextEditingController();
  Future<void> showDiolog(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.transparent,
          alignment: Alignment.topCenter,
          contentPadding: EdgeInsets.only(top: 50),
          content: Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(90), color: Colors.white),
            //height: 50,
            //alignment: Alignment.topCenter,

            child: Row(
              children: [
                Expanded(
                  //width: MediaQuery.of(context).size.width / 2,
                  child: TextField(
                    controller: searchTxt,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(20),
                      hintText: "Enter title",
                      suffixIcon: IconButton(
                        onPressed: () {
                          String searchText = searchTxt.text;
                          print({'This is text: ', searchText});
                        },
                        icon: Icon(Icons.search_rounded),
                        color: Colors.black,
                      ),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(40))),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
