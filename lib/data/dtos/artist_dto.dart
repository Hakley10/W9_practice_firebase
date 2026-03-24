import 'dart:convert';
import 'package:w9firebase/model/artists/artists.dart';

import '../../model/artists/artists.dart';

class ArtistDto {
  static const String nameKey = 'name';
  static const String genreKey = 'genre';
  static const String imageUrlKey = 'imageUrl';

  static Artists fromJson(String id, Map<String, dynamic> json) {
    assert(json[nameKey] is String);
    assert(json[genreKey] is String);
    assert(json[imageUrlKey] is String);

    return Artists(
      id: id,
      name: json[nameKey],
      genre: json[genreKey],
      imageUrl: json[imageUrlKey],
    );
  }

  Map<String, dynamic> toJson(Artists artist) {
    return {
      nameKey: artist.name,
      genreKey: artist.genre,
      imageUrlKey: artist.imageUrl.toString(),
    };
  }
}