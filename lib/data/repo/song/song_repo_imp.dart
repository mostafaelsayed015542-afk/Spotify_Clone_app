import 'package:dartz/dartz.dart';
import 'package:spotify/data/source/song/song_firebase.dart';
import 'package:spotify/domain/repo/song/song_repo.dart';
import 'package:spotify/service_locator.dart';

class SongRepoImp implements SongRepo {
  @override
  Future<Either> GetNewsSongs() async {
    return await sl<SongFireBaseSource>().GetNewsSongs();
  }

  @override
  Future<Either> GetPlayList() async {
    return await sl<SongFireBaseSource>().GetPlayList();
  }

  @override
  Future<Either> addOrRemoveFavoriteSong(String songid) async {
    return await sl<SongFireBaseSource>().addOrRemoveFavoriteSong(songid);
  }

  @override
  Future<bool> isFavoriteSong(String songid) async {
    return await sl<SongFireBaseSource>().isFavoriteSong(songid);
  }

  @override
  Future<Either> getFavoriteSongs() async {
    return await sl<SongFireBaseSource>().getFavoriteSongs();
  }
}
