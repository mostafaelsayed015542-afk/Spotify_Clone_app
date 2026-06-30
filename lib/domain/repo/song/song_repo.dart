import 'package:dartz/dartz.dart';

abstract class SongRepo {
  Future<Either> GetNewsSongs();
  Future<Either> GetPlayList();
  Future<Either> addOrRemoveFavoriteSong(String songid);
  Future<bool> isFavoriteSong(String songid);
  Future<Either> getFavoriteSongs();
}
