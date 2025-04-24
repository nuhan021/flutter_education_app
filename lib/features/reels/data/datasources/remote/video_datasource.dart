import 'package:dio/dio.dart';
import 'package:new_flutter_interview/core/utils/constant/api_url.dart';
import 'package:new_flutter_interview/features/reels/domain/entities/sort_video_model.dart';

class VideoDatasource {
  final Dio dio = Dio();

  Future<SortVideo> getVideo() async {
    try {
      final response = await dio.get(
        ApiUrl.videoUrl,
        options: Options(
          headers: {
            'Authorization': ApiUrl.apiKey,
          }
        )
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to load videos');
      }

      return SortVideo.fromJson(response.data);
    } catch (e){
      throw Exception(e.toString());
    }
  }
}