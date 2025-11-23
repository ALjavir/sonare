import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/instance_manager.dart';
import 'package:sonare/features/local_features/catagory/controller/catagory_controller.dart';
import 'package:sonare/features/local_features/catagory/widget/sorting/sorting_button_body.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class SortingButtonMain extends StatefulWidget {
  final String productPath;
  final RxString sortBy;

  const SortingButtonMain({
    super.key,
    required this.productPath,
    required this.sortBy,
  });

  @override
  State<SortingButtonMain> createState() => _SortingButtonMainState();
}

class _SortingButtonMainState extends State<SortingButtonMain> {
  final catagoryController = Get.put(CatagoryController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(50, 10, 50, 10),
      child: InkWell(
        onTap: () {
          showModalBottomSheet(
            //isScrollControlled: true,
            backgroundColor: Colors.transparent,
            context: context,
            builder: (context) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  width: double.maxFinite,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'P',
                              style: Fontstyle.thumbnile(
                                40,
                                Colors.red,
                                FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: 'rice',
                              style: Fontstyle.thumbnile(
                                20,
                                Colors.black45,
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          Get.back(); // close dialog
                          widget.sortBy.value = 'low to high';
                        },

                        child: RichText(
                          text: TextSpan(
                            children: [
                              WidgetSpan(
                                child: Image.asset(
                                  IconStyle.itemstarIcon(),
                                  color: Color(0xffCA1212),
                                  scale: 12,
                                ),
                              ),
                              TextSpan(
                                text: ' L',
                                style: Fontstyle.thumbnile(
                                  30,
                                  Colors.black,
                                  FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: 'ow To High  ',
                                style: Fontstyle.thumbnile(
                                  20,
                                  Colors.black,
                                  FontWeight.normal,
                                ),
                              ),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: Image.asset(
                                  IconStyle.rightIcon(),
                                  color: Color(0xffCA1212),
                                  scale: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          Get.back();
                          widget.sortBy.value = 'high to low';
                        },

                        child: RichText(
                          text: TextSpan(
                            children: [
                              WidgetSpan(
                                child: Image.asset(
                                  IconStyle.itemstarIcon(),
                                  color: Color(0xffCA1212),
                                  scale: 12,
                                ),
                              ),
                              TextSpan(
                                text: ' H',
                                style: Fontstyle.thumbnile(
                                  30,
                                  Colors.black,
                                  FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: 'igh To Low  ',
                                style: Fontstyle.thumbnile(
                                  20,
                                  Colors.black,
                                  FontWeight.normal,
                                ),
                              ),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: InkWell(
                                  onTap: () {},
                                  child: Image.asset(
                                    IconStyle.rightIcon(),
                                    color: Color(0xffCA1212),
                                    scale: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(color: Colors.red),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'D',
                              style: Fontstyle.thumbnile(
                                40,
                                Colors.red,
                                FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: 'ate',
                              style: Fontstyle.thumbnile(
                                20,
                                Colors.black45,
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          widget.sortBy.value = 'new to old';
                        },
                        child: RichText(
                          text: TextSpan(
                            children: [
                              WidgetSpan(
                                child: Image.asset(
                                  IconStyle.itemstarIcon(),
                                  color: Color(0xffCA1212),
                                  scale: 12,
                                ),
                              ),
                              TextSpan(
                                text: ' N',
                                style: Fontstyle.thumbnile(
                                  30,
                                  Colors.black,
                                  FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: 'ew To Old  ',
                                style: Fontstyle.thumbnile(
                                  20,
                                  Colors.black,
                                  FontWeight.normal,
                                ),
                              ),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: Image.asset(
                                  IconStyle.rightIcon(),
                                  color: Color(0xffCA1212),
                                  scale: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          widget.sortBy.value = 'old to new';
                        },
                        child: RichText(
                          text: TextSpan(
                            children: [
                              WidgetSpan(
                                child: Image.asset(
                                  IconStyle.itemstarIcon(),
                                  color: Color(0xffCA1212),
                                  scale: 12,
                                ),
                              ),
                              TextSpan(
                                text: ' O',
                                style: Fontstyle.thumbnile(
                                  30,
                                  Colors.black,
                                  FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: 'ld To New  ',
                                style: Fontstyle.thumbnile(
                                  20,
                                  Colors.black,
                                  FontWeight.normal,
                                ),
                              ),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: InkWell(
                                  onTap: () {},
                                  child: Image.asset(
                                    IconStyle.rightIcon(),
                                    color: Color(0xffCA1212),
                                    scale: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        child: SortingButtonBody(productPath: widget.productPath),
      ),
    );
  }
}
