part of 'news_songs_cubit.dart';

abstract class NewsSongsState {}

final class NewsSongsInitial extends NewsSongsState {}

final class NewsSongsLoading extends NewsSongsState {}

final class NewsSongsSuccess extends NewsSongsState {
  final List<SongEntity> songs;
  NewsSongsSuccess({required this.songs});
}

final class NewsSongsFailure extends NewsSongsState {
  final String error;
  NewsSongsFailure({required this.error});
}
