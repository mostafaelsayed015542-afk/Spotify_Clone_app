part of 'playlist_cubit.dart';

abstract class PlayListState {}

final class PlayListInitial extends PlayListState {}

final class PlayListLoading extends PlayListState {}

final class PlayListSuccess extends PlayListState {
  final List<SongEntity> songs;
  PlayListSuccess({required this.songs});
}

final class PlayListFailure extends PlayListState {
  final String error;
  PlayListFailure({required this.error});
}
