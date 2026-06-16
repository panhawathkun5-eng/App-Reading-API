import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../services/spotify_service.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
Widget build(BuildContext context) {
  final appState = context.read<AppStateProvider>();

  return Scaffold(
    appBar: AppBar(
      title: const Text('Spotify Artists'),
      actions: [
        IconButton(
          icon: Icon(
            context.watch<AppStateProvider>().isDarkMode
                ? Icons.light_mode
                : Icons.dark_mode,
          ),
          onPressed: () => appState.toggleTheme(),
        )
      ],
    ),
    body: FutureBuilder(
      future: SpotifyService().getFiveArtists(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final artists = snapshot.data!;

        return ListView.builder(
          itemCount: artists.length,
          itemBuilder: (context, index) {
            final artist = artists[index];

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(artist.imageUrl),
                ),
                title: Text(
                  artist.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(artist.genres.join(', ')),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(artist: artist),
                  ),
                ),
              ),
            );
          },
        );
      },
    ),
  );
}
}