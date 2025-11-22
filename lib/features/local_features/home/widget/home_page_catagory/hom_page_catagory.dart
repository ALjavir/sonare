import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class HomPageCatagory extends StatefulWidget {
  const HomPageCatagory({super.key});

  @override
  State<HomPageCatagory> createState() => _HomPageCatagoryState();
}

class _HomPageCatagoryState extends State<HomPageCatagory> {
  final routesController = Get.put(RoutesController());
  Map<int, dynamic> gridItemMap = {
    1: [IconStyle.iemIcon(), "In Ear Monitor", 'IEM'],
    2: [IconStyle.headphoneIcon(), "Headphone", 'Headphone'],
    3: [IconStyle.dacIcon(), "DAC/AMP", 'potableDac'],
    // 4: [IconStyle.iemIcon(), "In Ear Monitor", 'iemPath'],
    // 5: [IconStyle.headphoneIcon(), "Headphone", 'HeadphonePath'],
    // 6: [IconStyle.dacIcon(), "DAC/AMP", 'potableDacPath'],
    // 7: [IconStyle.iemIcon(), "In Ear Monitor", 'iemPath'],
    // 8: [IconStyle.headphoneIcon(), "Headphone", 'potableDacPath'],
  };

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
      itemCount: gridItemMap.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // number of columns
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8, // square items
      ),
      itemBuilder: (context, index) {
        final item = gridItemMap.values.elementAt(index);

        return InkWell(
          onTap: () async {
            routesController.catagory(item[2]);
            //await Get.to(() => ProductpageMain(productPath: item[2]));
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 3,
                  spreadRadius: 1,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(item[0], scale: 4),
                const SizedBox(height: 10),
                Text(
                  item[1],
                  style: Fontstyle.dis2front(14, Colors.black),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
