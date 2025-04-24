part of 'video_cubit.dart';

sealed class VideoState extends Equatable {
  const VideoState();
  @override
  List<Object> get props => [];
}

final class VideoInitial extends VideoState {}
final class VideoLoading extends VideoState {}
final class VideoSuccess extends VideoState {
  const VideoSuccess(this.videos);
  final SortVideo videos;
}
final class VideoError extends VideoState {
  const VideoError(this.message);
  final String message;
}
