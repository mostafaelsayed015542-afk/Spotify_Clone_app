import 'package:bloc/bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:meta/meta.dart';

part 'song_player_state.dart';

class SongPlayerCubit extends Cubit<SongPlayerState> {
  AudioPlayer audioPlayer = AudioPlayer();
  Duration songDuration = Duration(seconds: 0);
  Duration songPosition = Duration(seconds: 0);

  SongPlayerCubit() : super(SongPlayerInitial()) {
    audioPlayer.positionStream.listen((position) {
      songPosition = position;
      updatePlayer();
    });
    audioPlayer.durationStream.listen((duration) {
      songDuration = duration ?? Duration.zero;
      updatePlayer();
    });
  }
  void updatePlayer() {
    emit(SongPlayerSuccess());
  }

  Future<void> loadSong(String url) async {
    try {
      print('the url is :::::::...........................$url');
      await audioPlayer.setAsset('assets/$url');

      emit(SongPlayerSuccess());
    } on Exception catch (e) {
      emit(SongPlayerFailure(e.toString()));
    }
  }

  void playOrPause() {
    try {
      if (audioPlayer.playing) {
        audioPlayer.pause();
      } else {
        audioPlayer.play();
      }
      emit(SongPlayerSuccess());
    } on Exception catch (e) {
      emit(SongPlayerFailure(e.toString()));
    }
  }

  @override
  Future<void> close() async {
    await audioPlayer.dispose();
    return super.close();
  }
}
