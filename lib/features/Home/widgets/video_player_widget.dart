import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class AutoVideoPage extends StatefulWidget {
  const AutoVideoPage({super.key});

  @override
  State<AutoVideoPage> createState() => _AutoVideoPageState();
}

class _AutoVideoPageState extends State<AutoVideoPage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset('assets/video/video.mp4')
      ..setLooping(true) // يخليه يعيد تلقائي
      ..initialize().then((_) {
        _controller.play(); // تشغيل تلقائي
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // مهم جداً
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover, // يملأ الشاشة
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            ),
          )
        : const Center(child: CircularProgressIndicator());
  }
}
