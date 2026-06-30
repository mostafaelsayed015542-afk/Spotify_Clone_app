import 'package:spotify/core/configs/usecase/usecase.dart';
import 'package:spotify/domain/repo/song/song_repo.dart';
import 'package:spotify/service_locator.dart';

class CheckIfFavoriteUsecase extends Usecase<bool, dynamic> {
  @override
  Future<bool> call({params}) async {
    return await sl<SongRepo>().isFavoriteSong(params);
  }
}
