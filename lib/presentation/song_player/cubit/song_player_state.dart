part of 'song_player_cubit.dart';

@immutable
abstract class SongPlayerState {}

final class SongPlayerInitial extends SongPlayerState {}

class SongPlayerLoading extends SongPlayerState {}

class SongPlayerSuccess extends SongPlayerState {}

class SongPlayerFailure extends SongPlayerState {
  final String error;
  SongPlayerFailure(this.error);
}
