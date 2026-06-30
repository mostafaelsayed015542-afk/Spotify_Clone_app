import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify/data/model/song/song_model.dart';
import 'package:spotify/domain/entities/song/song_entity.dart';
import 'package:spotify/domain/usecase/song/add_or_remove_favorite_songs.dart';
import 'package:spotify/service_locator.dart';

abstract class SongFireBaseSource {
  Future<Either> GetNewsSongs();
  Future<Either> GetPlayList();
  Future<Either> addOrRemoveFavoriteSong(String songid);
  Future<bool> isFavoriteSong(String songid);
  Future<Either> getFavoriteSongs();
}

class SongFireBaseSourceImpl extends SongFireBaseSource {
  @override
  Future<Either> GetNewsSongs() async {
    try {
      List<SongEntity> songs = [];

      var data = await FirebaseFirestore.instance
          .collection('music_assets')
          .get();

      for (var item in data.docs) {
        var songmodel = SongModel.fromjson(item.data());
        bool isFavorite = await sl<IsFavoriteSongUsecase>().call(
          params: item.reference.id,
        );
        songmodel.isFavorite = isFavorite;
        songmodel.id = item.reference.id;
        songs.add(songmodel.toEntity());
      }

      return right(songs);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either> GetPlayList() async {
    try {
      List<SongEntity> songs = [];

      var data = await FirebaseFirestore.instance
          .collection('music_assets')
          .get();

      for (var item in data.docs) {
        var songmodel = SongModel.fromjson(item.data());
        bool isFavorite = await sl<IsFavoriteSongUsecase>().call(
          params: item.reference.id,
        );
        songmodel.isFavorite = isFavorite;
        songmodel.id = item.reference.id;
        songs.add(songmodel.toEntity());
      }

      return right(songs);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either> addOrRemoveFavoriteSong(String songid) async {
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    var user = firebaseAuth.currentUser;
    String uid = user!.uid;
    late bool isFavorite;

    try {
      QuerySnapshot favoriteSong = await firebaseFirestore
          .collection('Users')
          .doc(uid)
          .collection('favorites')
          .where('SongId', isEqualTo: songid)
          .get();

      if (favoriteSong.docs.isNotEmpty) {
        await favoriteSong.docs.first.reference.delete();
        isFavorite = false;
      } else {
        await firebaseFirestore
            .collection('Users')
            .doc(uid)
            .collection('favorites')
            .add({'SongId': songid});
        isFavorite = true;
      }
      return Right(isFavorite);
    } on Exception catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<bool> isFavoriteSong(String songid) async {
    try {
      FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
      FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      var user = firebaseAuth.currentUser;
      String uid = user!.uid;

      QuerySnapshot favoriteSong = await firebaseFirestore
          .collection('Users')
          .doc(uid)
          .collection('favorites')
          .where('SongId', isEqualTo: songid)
          .get();
      print('Documents Found: ${favoriteSong.docs.length}');
      if (favoriteSong.docs.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } on Exception catch (_) {
      return false;
    }
  }

  @override
  Future<Either> getFavoriteSongs() async {
    FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    try {
      var data = await firebaseFirestore
          .collection('Users')
          .doc(firebaseAuth.currentUser?.uid)
          .collection('favorites')
          .get();
      List<SongEntity> favoriteSongs = [];
      for (var element in data.docs) {
        String songId = element['SongId'];
        var song = await firebaseFirestore
            .collection('music_assets')
            .doc(songId)
            .get();
        SongModel songModel = SongModel.fromjson(song.data()!);
        songModel.isFavorite = true;
        songModel.id = songId;
        favoriteSongs.add(songModel.toEntity());
      }
      return right(favoriteSongs);
    } on Exception catch (_) {
      return left("An unknown error occurred");
    }
  }
}
