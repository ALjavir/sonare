import 'package:flutter/material.dart';
import 'package:sonare/features/local_features/home/controller/home_controller.dart';
import 'package:video_player/video_player.dart';

class MyvideoPlayer extends StatefulWidget {
  final HomeController homeController;
  const MyvideoPlayer({super.key, required this.homeController});

  @override
  State<MyvideoPlayer> createState() => _MyvideoPlayerState();
}

class _MyvideoPlayerState extends State<MyvideoPlayer> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    // ignore: non_constant_identifier_names
    final VideoUrl = widget.homeController.videoUrl.url;

    _controller = VideoPlayerController.networkUrl(Uri.parse(VideoUrl))
      ..initialize().then((_) {
        setState(() {}); // refresh when ready
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.bottomRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: double.maxFinite,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black45,
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: FittedBox(
                fit: BoxFit.cover, // behave like Image.fit = BoxFit.cover
                child: SizedBox(
                  width: _controller.value.size.width,
                  height: _controller.value.size.height,
                  child: VideoPlayer(_controller),
                ),
              ),
            ),
          ),
        ),

        // Play / Pause Button Only
        Container(
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.white70,
                blurRadius: 8,
                spreadRadius: 1,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () {
              setState(() {
                _controller.value.isPlaying
                    ? _controller.pause()
                    : _controller.play();
              });
            },
            icon: Icon(
              _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
            ),
          ),
        ),
      ],
    );
  }
}
// Container(
                      //   height: double.maxFinite,
                      //   decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(12),
                      //     boxShadow: [
                      //       BoxShadow(
                      //         color: Colors.black45,
                      //         blurRadius: 4,
                      //         spreadRadius: 1,
                      //         offset: const Offset(0, 0),
                      //       ),
                      //     ],
                      //     image: DecorationImage(
                      //       // colorFilter: ColorFilter.mode(
                      //       //   Colors.black45,
                      //       //   BlendMode.darken,
                      //       // ),
                      //       image: AssetImage("lib/assets/images/s1.jpg"),
                      //       fit: BoxFit.cover,
                      //     ),
                      //   ),
                      //   child: Container(
                      //     padding: EdgeInsets.all(10),
                      //     decoration: BoxDecoration(
                      //       borderRadius: BorderRadius.circular(12),
                      //       //color: Colors.black26,
                      //       image: DecorationImage(
                      //         image: AssetImage("lib/assets/images/bg (2).gif"),
                      //         opacity: 0.3,
                      //         fit: BoxFit.cover,
                      //       ),
                      //     ),
                      //     child: Column(
                      //       crossAxisAlignment: CrossAxisAlignment.end,
                      //       mainAxisAlignment: MainAxisAlignment.end,
                      //       children: [
                      //         RichText(
                      //           text: TextSpan(
                      //             children: [
                      //               TextSpan(
                      //                 text: "L",
                      //                 style: Fontstyle.thumbnile(
                      //                   50,
                      //                   Colors.white,
                      //                   FontWeight.normal,
                      //                 ),
                      //               ),
                      //               TextSpan(
                      //                 text: 'uxury Sound. Engineered for You',
                      //                 style: Fontstyle.thumbnile(
                      //                   25,
                      //                   Colors.white,
                      //                   FontWeight.normal,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //         Container(
                      //           decoration: BoxDecoration(
                      //             color: Colors.white,
                      //             borderRadius: BorderRadius.circular(30),
                      //             boxShadow: [
                      //               BoxShadow(
                      //                 color: Colors.white70,
                      //                 blurRadius: 8,
                      //                 spreadRadius: 1,
                      //                 offset: const Offset(0, 0),
                      //               ),
                      //             ],
                      //           ),
                      //           child: IconButton(
                      //             onPressed: () {
                      //               controller.nextPage(
                      //                 duration: const Duration(
                      //                   milliseconds: 400,
                      //                 ),
                      //                 curve: Curves.easeInOut,
                      //               );
                      //             },
                      //             icon: Image.asset(
                      //               IconStyle.rightIcon(),
                      //               scale: 16,
                      //             ),
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),