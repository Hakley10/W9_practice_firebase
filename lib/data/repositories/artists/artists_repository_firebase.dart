import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../model/artists/artists.dart';
import '../../dtos/artist_dto.dart';
import 'artists_repository.dart';

class ArtistsRepositoryFirebase extends ArtistsRepository {
  final Uri artistsUri = Uri.https(
    'w9-dto-practice-default-rtdb.asia-southeast1.firebasedatabase.app', 
    '/artists.json'
  );

  @override
  Future<List<Artists>> fetchArtists() async {
    final http.Response response = await http.get(artistsUri);

    if (response.statusCode == 200) {
      Map<String, dynamic> artistsJson = json.decode(response.body);
      return artistsJson.entries
          .map((entry) => ArtistDto.fromJson(entry.key, entry.value))
          .toList();
    } else {
      throw Exception('Failed to load artists');
    }
  }

  @override
  Future<Artists?> fetchArtistById(String id) async {
    final http.Response response = await http.get(
      Uri.https(
        'w9-dto-practice-default-rtdb.asia-southeast1.firebasedatabase.app', 
        '/artists/$id.json'
      )
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> artistJson = json.decode(response.body);
      return ArtistDto.fromJson(id, artistJson);
    } else {
      throw Exception('Failed to load artist');
    }
  }
}