import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/global/widget/animation/myAnimatedPhysicalModel.dart';
import 'package:sonare/global/widget/animation/myFadeTransition.dart';
import 'package:sonare/global/widget/errors/errorWidget_Image.dart';
import 'package:sonare/global/widget/loading/loading.dart';

class ProductpageWidget1Img extends StatefulWidget {
  final List<String> imageList;
  final productModel item;
  const ProductpageWidget1Img({
    super.key,
    required this.imageList,
    required this.item,
  });

  @override
  State<ProductpageWidget1Img> createState() => _ProductpageWidget1ImgState();
}

class _ProductpageWidget1ImgState extends State<ProductpageWidget1Img> {
  RxBool shouldAnimate = true.obs;
  RxInt Imagenum = 0.obs;
  final ScrollController _scrollController = ScrollController();

  void imageMove(int index) {
    double itemWidth = 100; // Estimate or measure your item width + margin
    _scrollController.animateTo(
      index * itemWidth,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
          child: Obx(() {
            return MyAnimatedPhysicalModel(
              padding: 0,
              shouldAnimate: shouldAnimate.value,
              child: Container(
                color: Colors.white,
                height: 250,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: MyFadeTransition(
                        duration: Duration(seconds: 1),
                        curve: Easing.legacy,
                        child: CachedNetworkImage(
                          key: ValueKey(widget.imageList[Imagenum.value]),
                          alignment: Alignment.center,
                          imageUrl: widget.imageList[Imagenum.value],
                          fit: BoxFit.contain,
                          width: 350,
                          placeholder: (context, url) => Center(
                            child: Loading(),

                            //  CircularProgressIndicator(
                            //     color: const Color.fromRGBO(0, 0, 0, 0.541)
                          ),
                          errorWidget: (context, url, error) =>
                              ErrorwidgetImage(),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            shouldAnimate.value = true;
                            if (Imagenum.value > 0) {
                              imageMove(Imagenum.value);
                              Imagenum--;
                            } else {
                              Imagenum.value = widget.imageList.length - 1;
                              imageMove(Imagenum.value);
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.black26,
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(12),
                              ),
                            ),
                            height: double.maxFinite,
                            child: Icon(Icons.arrow_back, color: Colors.white),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            shouldAnimate.value = true;
                            if (widget.imageList.length - 1 > Imagenum.value) {
                              imageMove(Imagenum.value);
                              Imagenum++;
                            } else {
                              Imagenum.value = 0;
                              imageMove(Imagenum.value);
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black26,
                              borderRadius: BorderRadius.horizontal(
                                right: Radius.circular(12),
                              ),
                            ),
                            padding: EdgeInsets.all(6),
                            height: double.maxFinite,
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
        Container(
          height: 100,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: widget.imageList.length,
            itemBuilder: (context, index) {
              //print('this is Nindex: ' + index.toString());
              return InkWell(
                onTap: () {
                  shouldAnimate.value = true;
                  Imagenum.value = index;
                  imageMove(Imagenum.value);
                },
                child: Obx(
                  () => Container(
                    foregroundDecoration: BoxDecoration(
                      color: Imagenum == index
                          ? Colors.transparent
                          : Colors.black45,
                    ),
                    margin: EdgeInsets.all(6),
                    child: CachedNetworkImage(
                      imageUrl: widget.imageList[index],
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
