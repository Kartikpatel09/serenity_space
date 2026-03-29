import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:serenity_space/core/app_export.dart';
import 'package:serenity_space/presentation/video_player/video_player_widget.dart';

class PlayList extends StatelessWidget {
  final Map<String, Map<String, String?>> videos;

  const PlayList({Key? key, required this.videos}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appTheme.orange50,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(LineAwesomeIcons.angle_left),
        ),
        title: const Text("Playlist"),
      ),
      backgroundColor: appTheme.orange50,
      body: ListView.builder(
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final videoTitle = videos.keys.elementAt(index);
          final videoDescription = videos[videoTitle]!['description'] ?? '';
          final videoUrl = videos[videoTitle]!['url'] ?? '';

          return VideoTile(
            title: videoTitle,
            description: videoDescription,
            videoUrl: videoUrl,
          );
        },
      ),
    );
  }
}

class VideoTile extends StatefulWidget {
  final String title;
  final String description;
  final String videoUrl;

  const VideoTile({
    Key? key,
    required this.title,
    required this.description,
    required this.videoUrl,
  }) : super(key: key);

  @override
  _VideoTileState createState() => _VideoTileState();
}

class _VideoTileState extends State<VideoTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(0, 10, 0, 25),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                onTap: () {
                  setState(() {
                    _expanded = !_expanded;
                  });
                },
                title: Text(
                  widget.title,
                  maxLines: 3,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                leading: SizedBox(
                  child: GestureDetector(
                    onTap: () {
                      Get.to(VideoPlayer(videoUrl: widget.videoUrl));
                    },
                    child: Image.network(
                      'https://img.youtube.com/vi/${widget.videoUrl.split('v=')[1]}/mqdefault.jpg',
                      fit: BoxFit.contain,
                      scale: 1,
                    ),
                  ),
                ),
              ),
              if (_expanded)
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 10, 15, 15),
                  child: Text(
                    widget.description,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
