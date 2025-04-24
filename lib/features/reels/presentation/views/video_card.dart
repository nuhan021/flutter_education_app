import 'package:flutter/material.dart';
import 'package:new_flutter_interview/core/resources/media_res.dart';
import 'package:video_player/video_player.dart';

class VideoCard extends StatefulWidget {
  const VideoCard({
    super.key,
    required this.videoUrl,
    required this.title,
    required this.img,
  });

  final String videoUrl;
  final String img;
  final String title;

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller =
        VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
          ..initialize().then((_) {
            setState(() {});
            _controller.play(); // optional
          })
          ..value.isBuffering;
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
      } else {
        _controller.play();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? Stack(
          fit: StackFit.expand,
          children: [
            GestureDetector(
              onTap: _togglePlayPause,
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundImage: NetworkImage(
                          'https://st4.depositphotos.com/12985790/23091/i/450/depositphotos_230914334-stock-photo-portrait-smiling-businesswoman-eyeglasses-workplace.jpg',
                        ),
                        backgroundColor: Colors.transparent,
                      ),
                      const SizedBox(width: 10,),
                      Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 10,),

                      Container(
                        height: 30,
                        width: 70,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                        ),
                        child: Text('Follow', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),),
                      ),

                      const SizedBox(width: 10,),

                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                        ),
                        child: Icon(Icons.thumb_up_alt_outlined, color: Colors.black,),
                      )
                    ],
                  ),

                  const SizedBox(height:10,),

                  Text('Start Learning Vocabulary Today!', style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),),

                  const SizedBox(height: 10,),

                  Text('So what is the necessary to learn vocabulary in today world. Everyone is learn.....read more',overflow: TextOverflow.clip, style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),)
                ],
              ),
            ),
          ],
        )
        : Image.network(widget.img);
  }
}
