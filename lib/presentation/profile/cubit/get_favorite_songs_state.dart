part of 'get_favorite_songs_cubit.dart';

@immutable
sealed class GetFavoriteSongsState {}

final class GetFavoriteSongsInitial extends GetFavoriteSongsState {}

final class GetFavoriteSongsLoading extends GetFavoriteSongsState {}

final class GetFavoriteSongsSuccess extends GetFavoriteSongsState {
  final List<SongEntity> favoriteSongs;
  GetFavoriteSongsSuccess({required this.favoriteSongs});
}

final class GetFavoriteSongsFailure extends GetFavoriteSongsState {
  final String error;
  GetFavoriteSongsFailure({required this.error});
}
