import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/domain/entities/song/song_entity.dart';
import 'package:spotify/domain/usecase/song/get_news_songs.dart';
import 'package:spotify/service_locator.dart';
part 'news_songs_state.dart';

class NewsSongsCubit extends Cubit<NewsSongsState> {
  NewsSongsCubit() : super(NewsSongsLoading());
  Future<void> getNewsSongs() async {
    emit(NewsSongsLoading());
    var result = await sl<GetNewsSongsUseCase>().call();
    result.fold(
      (l) {
        emit(NewsSongsFailure(error: l.toString()));
      },
      (r) {
        emit(NewsSongsSuccess(songs: r));
      },
    );
  }
}
