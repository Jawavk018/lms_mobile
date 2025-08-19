import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';
import '../common/app_text.dart'; // Ensure this import matches your project structure

class VideoPlay extends StatefulWidget {
  final String videoUrl;
  final String title;
  final ValueChanged<double> onCurrentTimeChanged; // Send as seconds

  const VideoPlay(
      this.videoUrl,
      this.title, {
        required this.onCurrentTimeChanged,
        Key? key,
      }) : super(key: key);

  @override
  State<VideoPlay> createState() => _VideoPlayState();
}

class _VideoPlayState extends State<VideoPlay> {
  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;

  @override
  void initState() {
    super.initState();
    _videoPlayerController = VideoPlayerController.network(widget.videoUrl);
    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      autoPlay: true,
      looping: true,
    );

    _videoPlayerController.addListener(() {
      if (mounted) {
        final currentPosition = _videoPlayerController.value.position;
        widget.onCurrentTimeChanged(currentPosition.inSeconds.toDouble()); // Send as seconds
      }
    });
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Use your custom color or AppColors.darkBlack
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white), // Use your custom color or AppColors.white
        backgroundColor: Colors.black, // Use your custom color or AppColors.black
        title: Align(
          alignment: Alignment.topLeft,
          child: AppText(text: widget.title, fontSize: 16, color: Colors.white), // Use your custom text widget
        ),
      ),
      body: Chewie(
        controller: _chewieController,
      ),
    );
  }
}
