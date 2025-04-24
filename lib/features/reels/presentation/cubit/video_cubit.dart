import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:new_flutter_interview/features/reels/data/datasources/remote/video_datasource.dart';
import 'package:new_flutter_interview/features/reels/domain/entities/sort_video_model.dart';

part 'video_state.dart';

class VideoCubit extends Cubit<VideoState> {
  final VideoDatasource _datasource;
  VideoCubit(this._datasource) : super(VideoInitial());

  Future<void> getVideo() async {
    emit(VideoLoading());
    try {
      final response = await _datasource.getVideo();
      emit(VideoSuccess(response));
    } catch (e) {
      emit(VideoError(e.toString()));
    }
  }
}
