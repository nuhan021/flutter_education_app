import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_flutter_interview/core/common/apps/sort_video_provider.dart';
import 'package:new_flutter_interview/features/reels/presentation/views/video_card.dart';
import 'package:provider/provider.dart';

import '../cubit/video_cubit.dart';

class ReelsScreen extends StatefulWidget {
  ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  @override
  void initState() {
    context.read<VideoCubit>().getVideo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VideoCubit, VideoState>(
      listener: (context, state) {
        if (state is VideoSuccess) {
          Provider.of<SortVideoProvider>(
            context,
            listen: false,
          ).setSortVideo(state.videos);
        }

        if (state is VideoError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is VideoLoading)
          return Center(child: const CircularProgressIndicator());
        if (state is VideoSuccess) {
          final videos =
              Provider.of<SortVideoProvider>(context, listen: false).videos;
          return PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: videos?.length,
            itemBuilder: (context, index) {
              final video = videos![index];
              return VideoCard(
                videoUrl: video.videoFiles.first.link.toString(),
                img: video.image,
                title: video.user.name,
              );
            },
          );
        }

        return Placeholder();
      },
    );
  }
}
