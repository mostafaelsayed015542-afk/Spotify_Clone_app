import 'package:spotify/domain/entities/song/song_entity.dart';

class SongModel {
  String? title;
  String? artist;
  String? name;
  String? path;
  String? id;
  bool? isFavorite;

  SongModel({
    required this.title,
    required this.artist,
    required this.name,
    required this.path,
    required this.id,
    required this.isFavorite,
  });

  SongModel.fromjson(Map<String, dynamic> json) {
    artist = json['artist'];
    name = json['name'];
    path = json['path'];
    title = json['title'];
  }
}

extension songmodelToEntity on SongModel {
  SongEntity toEntity() {
    return SongEntity(
      title: title!,
      artist: artist!,
      name: name!,
      path: path!,
      id: id!,
      isFavorite: isFavorite!,
    );
  }
}
