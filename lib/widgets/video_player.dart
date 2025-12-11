import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mouqawel_app/widgets/custom_line.dart';
import 'package:mouqawel_app/widgets/sponsors_carousel.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key});

  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  bool _isFabVisible = true; // To control FloatingActionButton visibility
  bool _isPlaying = false; // To track video playing state

  @override
  void initState() {
    super.initState();
    _controller =
        VideoPlayerController.asset('assets/images/Guide_d_utilisation.mp4')
          ..initialize().then((_) {
            setState(() {}); // Update the UI when the video is loaded
          });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _isPlaying = false;
        _isFabVisible = true; // Show FAB when video pauses
      } else {
        _controller.play();
        _isPlaying = true;
        _isFabVisible = false; // Hide FAB when video plays
      }
    });
  }

  void _onVideoTap() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _isPlaying = false;
        _isFabVisible = true; // Show FAB when video pauses
      } else if (!_controller.value.isPlaying) {
        _controller.play();
        _isPlaying = true;
        _isFabVisible = false; // Hide FAB when video plays
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 15, bottom: 25),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Guides d'utilisation".tr(),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                  const CustomLine(),
                ],
              ),
            ),

            Stack(
              children: [
                GestureDetector(
                  onTap: _onVideoTap, // Tap on video to pause
                  child: _controller.value.isInitialized
                      ? SizedBox(
                          height: 350, // Adjust the height as needed
                          child: AspectRatio(
                            aspectRatio: _controller.value.aspectRatio,
                            child: VideoPlayer(_controller),
                          ),
                        )
                      : const CircularProgressIndicator(),
                ),
                Positioned(
                  bottom: 160,
                  left: 62,
                  height: 40,
                  width: 40,
                  child: AnimatedOpacity(
                    opacity: _isFabVisible
                        ? 1.0
                        : 0.0, // Fade in/out based on visibility
                    duration: const Duration(
                        milliseconds: 1200), // Animation duration
                    child: FloatingActionButton(
                      backgroundColor: Colors.yellow[100]?.withOpacity(0.8),
                      onPressed: _togglePlayPause, // Toggle play/pause
                      child: Icon(
                        _controller.value.isPlaying
                            ? Icons.pause
                            : Icons.play_arrow,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Sponsors'.tr(),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const CustomLine(),
            const SponsorsCarousel(), // Add the carousel below the custom line
          ],
        ),
      ),
    );
  }
}
