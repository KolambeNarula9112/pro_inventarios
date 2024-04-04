import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerWidget extends StatefulWidget {
  final String videoPath;
  final double aspectRatio, iconSize;

  const VideoPlayerWidget({super.key, this.aspectRatio = -1, required this.videoPath, this.iconSize = 35});

  @override
  VideoPlayerWidgetState createState() => VideoPlayerWidgetState();
}

class VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(File(widget.videoPath));
    _initializeVideoPlayerFuture = _controller.initialize();
    // _controller.setLooping(false);
    // _controller.play();
    _controller.addListener(() {
      if(_controller.value.isCompleted) {
        _controller.pause();
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          // If the VideoPlayerController has finished initialization, use it to display the video
          return AspectRatio(
            aspectRatio: (widget.aspectRatio == -1)? _controller.value.aspectRatio: widget.aspectRatio,
            child: Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(_controller),
                IconButton(
                  icon: _controller.value.isPlaying ?
                  const Icon(
                    Icons.pause,
                    color: Colors.white,
                  ) :
                  Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: widget.iconSize,
                  ),
                  onPressed: () {
                    setState(() {
                      if (_controller.value.isPlaying) {
                        _controller.pause();
                      } else {
                        _controller.play();
                      }
                    });
                  },
                ),
              ],
            ),
          );
        } else {
          // If the VideoPlayerController is still initializing, display a loading spinner
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller
        .dispose(); // Dispose the VideoPlayerController when the widget is removed from the widget tree
  }
}
