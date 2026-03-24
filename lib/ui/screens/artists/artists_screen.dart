import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/artists/artists_repository.dart';
import 'view_model/artists_view_model.dart';
import 'widgets/artist_content.dart';
import '../../../ui/states/player_state.dart';

class ArtistScreen extends StatelessWidget {
  const ArtistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ArtistsViewModel(
        artistsRepository: context.read<ArtistsRepository>(),
        playerState: context.read<PlayerState>(),
      ),
      child: ArtistsContent(),
    );
  }
}