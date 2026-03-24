import 'package:flutter/material.dart';
import '../../../../data/repositories/artists/artists_repository.dart';
import '../../../../model/artists/artists.dart';
import '../../../states/player_state.dart';
import '../../../utils/async_value.dart';

class ArtistsViewModel extends ChangeNotifier {
  final ArtistsRepository artistsRepository;
  final PlayerState playerState;

  AsyncValue<List<Artists>> artistsValue = AsyncValue.loading();

  ArtistsViewModel({required this.artistsRepository, required this.playerState}) {
    playerState.addListener(notifyListeners);
    _init();
  }

  @override
  void dispose() {  
    playerState.removeListener(notifyListeners);
    super.dispose();
  }

  void _init() async {
    fetchArtists();
  }

  void fetchArtists() async {
    artistsValue = AsyncValue.loading();
    notifyListeners();

    try {
      List<Artists> artists = await artistsRepository.fetchArtists();
      artistsValue = AsyncValue.success(artists);
    } catch (e) {
      artistsValue = AsyncValue.error(e);
    }
     notifyListeners();

  }
}