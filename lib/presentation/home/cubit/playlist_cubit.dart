import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/domain/entities/song/song_entity.dart';
import 'package:spotify/domain/usecase/song/get_play_list.dart';
import 'package:spotify/service_locator.dart';
part 'playlist_state.dart';

class PlayListCubit extends Cubit<PlayListState> {
  PlayListCubit() : super(PlayListLoading());
  Future<void> getPlayList() async {
    emit(PlayListLoading());
    var result = await sl<GetPlayListUseCase>().call();
    result.fold(
      (l) {
        emit(PlayListFailure(error: l.toString()));
      },
      (r) {
        emit(PlayListSuccess(songs: r));
      },
    );
  }
}
