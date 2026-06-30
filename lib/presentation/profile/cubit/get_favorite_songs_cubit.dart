import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/domain/entities/song/song_entity.dart';
import 'package:spotify/domain/usecase/song/get_favorite_songs.dart';
import 'package:spotify/service_locator.dart';

part 'get_favorite_songs_state.dart';

class GetFavoriteSongsCubit extends Cubit<GetFavoriteSongsState> {
  GetFavoriteSongsCubit() : super(GetFavoriteSongsInitial());
  Future<void> getFavoriteSongs() async {
    List<SongEntity> favoriteSongs = [];
    emit(GetFavoriteSongsLoading());
    var result = await sl<GetFavoriteSongsUseCase>().call();
    result.fold(
      (l) {
        emit(GetFavoriteSongsFailure(error: l));
      },
      (r) {
        favoriteSongs = r;
        emit(GetFavoriteSongsSuccess(favoriteSongs: favoriteSongs));
      },
    );
  }
}
