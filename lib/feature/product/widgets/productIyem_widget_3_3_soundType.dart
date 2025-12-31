import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/global/widget/animation/animationDelay.dart';
import 'package:sonare/global/widget/animation/myAnimatedPhysicalModel.dart';
import 'package:sonare/global/widget/loading/loading.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class ProductiyemWidget33Soundtype extends StatefulWidget {
  final productModel item;
  const ProductiyemWidget33Soundtype({super.key, required this.item});

  @override
  State<ProductiyemWidget33Soundtype> createState() =>
      _ProductiyemWidget33SoundtypeState();
}

class _ProductiyemWidget33SoundtypeState
    extends State<ProductiyemWidget33Soundtype> {
  //////////////////////////////////////////////////////////////////pageView_Contoller part/////////////////////////////////
  RxBool shouldAnimate = true.obs;

  PageController controller1 = PageController();
  late final PageController controller2;

  double currentPageValue1 = 0.0;
  int currentPageValue2 = 0;

  @override
  void initState() {
    super.initState();
    controller1.addListener(() {
      setState(() {
        currentPageValue1 = controller1.page ?? 0.0;
      });
    });
    controller2 = PageController();
  }

  @override
  void dispose() {
    controller1.dispose();
    controller2.dispose();

    super.dispose();
  }
  ///////////////////////////////////////////////////////////////finish/////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      onExpansionChanged: (value) {
        shouldAnimate.value = false;
      },
      childrenPadding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      minTileHeight: 60,
      initiallyExpanded: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: Colors.white, width: 0),
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      collapsedIconColor: Colors.black,
      iconColor: Colors.red,
      tilePadding: const EdgeInsets.fromLTRB(15, 13, 15, 8),
      leading: Transform.scale(
        scale: 1.4,
        child: Image.asset(IconStyle.itemSoundIcon()),
      ),
      title: RichText(
        text: TextSpan(
          children: [
            TextSpan(text: "T", style: Fontstyle.dis2front(30, Colors.black)),
            TextSpan(
              text: "he Sonic Profile of ",
              style: Fontstyle.dis2front(20, Colors.black45),
            ),
            TextSpan(text: widget.item.name, style: Fontstyle.nameFront(20)),
          ],
        ),
      ),
      children: [
        Container(
          height: 450,
          decoration: BoxDecoration(color: Colors.transparent),
          width: double.maxFinite,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PageView.builder(
                controller: controller1,
                physics: const ClampingScrollPhysics(),
                itemCount: widget.item.soundType!.length,
                //onPageChanged: (index) => setState(() => controller = index),
                itemBuilder: (context, index) {
                  final soundT = widget.item.soundType![index];
                  if (index != 0) {
                    shouldAnimate.value = true;
                  }

                  return Transform.scale(
                    scale: 1 - (currentPageValue1 - index).abs() * 0.5,
                    child: Opacity(
                      opacity: 1 - (currentPageValue1 - index).abs() * 0.5,
                      child: InkWell(
                        onTap: () {
                          shouldAnimate.value = true;
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Obx(() {
                            return MyAnimatedPhysicalModel(
                              padding: 10,
                              shouldAnimate: shouldAnimate.value,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 10,
                                children: [
                                  Text(
                                    soundT.title,
                                    style: Fontstyle.nameFront(20),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImage(
                                        imageUrl: soundT.image,
                                        fit: BoxFit.cover,
                                        //  height: 200,
                                        width: double.maxFinite,
                                        placeholder: (context, url) =>
                                            Center(child: Loading()),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 0,
                                    child: Text(
                                      soundT.text,
                                      softWrap: true,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.justify,
                                      style: Fontstyle.spcfront(
                                        16,
                                        Colors.black54,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  );
                },
              ),
              IconButton(
                onPressed: () {
                  shouldAnimate.value = true;
                  //////////////////////////////////////////////////////Insider PageView And Item Show////////////////////////////
                  showDialog(
                    context: context,
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, setState) {
                          return Stack(
                            children: [
                              PageView.builder(
                                controller: controller2,
                                physics: const ClampingScrollPhysics(),
                                itemCount: widget.item.soundType!.length,
                                onPageChanged: (index) {
                                  setState(() {
                                    currentPageValue2 = index;
                                  });
                                },
                                itemBuilder: (context, index) {
                                  final soundT = widget.item.soundType![index];
                                  return Animationdelay(
                                    delay: Duration(milliseconds: 400),
                                    child: SingleChildScrollView(
                                      padding: EdgeInsets.fromLTRB(
                                        8,
                                        50,
                                        8,
                                        10,
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          spacing: 10,
                                          children: [
                                            Text(
                                              soundT.title,
                                              style: Fontstyle.nameFront(22),
                                            ),
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: CachedNetworkImage(
                                                imageUrl: soundT.image,
                                                fit: BoxFit.cover,
                                                width: double.infinity,
                                                placeholder: (context, url) =>
                                                    const Center(
                                                      child: Loading(),
                                                    ),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              soundT.text,
                                              textAlign: TextAlign.justify,
                                              style: Fontstyle.spcfront(
                                                18,
                                                Colors.black54,
                                              ),
                                            ),
                                            const SizedBox(height: 30),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              Positioned(
                                bottom: 20,
                                left: 0,
                                right: 0,
                                child: Column(
                                  children: [
                                    IconButton(
                                      padding: EdgeInsets.all(10),
                                      onPressed: () =>
                                          Navigator.of(context).pop(),
                                      icon: const Icon(
                                        Icons.cancel_outlined,
                                        size: 50,
                                        color: Colors.red,
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: List.generate(
                                        widget.item.soundType!.length,
                                        (i) {
                                          final active = i == currentPageValue2;
                                          return AnimatedContainer(
                                            duration: const Duration(
                                              milliseconds: 200,
                                            ),
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 4,
                                            ),
                                            width: active ? 12 : 8,
                                            height: active ? 12 : 8,
                                            decoration: BoxDecoration(
                                              color: active
                                                  ? Colors.black
                                                  : Colors.grey.shade400,
                                              shape: BoxShape.circle,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
                icon: Card(
                  color: Colors.white60,
                  child: Image.asset(
                    IconStyle.itemReadMoreIcon(),
                    color: Colors.black,
                    scale: 8,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.item.soundType!.length, (i) {
            final active = i == currentPageValue1.round();
            //  print("Listview 1: $_currentPage1");
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: active ? 12 : 8,
              height: active ? 12 : 8,
              decoration: BoxDecoration(
                color: active ? Colors.black : Colors.grey.shade400,
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
      ],
    );
  }
}
