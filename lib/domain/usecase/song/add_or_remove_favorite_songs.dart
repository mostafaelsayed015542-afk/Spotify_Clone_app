import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecase/usecase.dart';
import 'package:spotify/domain/repo/song/song_repo.dart';

import 'package:spotify/service_locator.dart';

class AddOrRemoveFavoriteSongsUsecase implements Usecase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<SongRepo>().addOrRemoveFavoriteSong(params);
  }
}

class IsFavoriteSongUsecase implements Usecase<bool, dynamic> {
  @override
  Future<bool> call({params}) async {
    return await sl<SongRepo>().isFavoriteSong(params);
  }
}
