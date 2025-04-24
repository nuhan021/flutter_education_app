import 'package:flutter/widgets.dart';
import 'package:new_flutter_interview/features/reels/domain/entities/sort_video_model.dart';

class SortVideoProvider extends ChangeNotifier {
  SortVideo? _sortVideo;
  SortVideo? get sortVideo => _sortVideo;
  List<Video>? get videos => _sortVideo?.videos;

  void setSortVideo(SortVideo response) {
    _sortVideo = response;
    notifyListeners();
  }
}