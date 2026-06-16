import 'package:flutter/material.dart';
import '../models/albums.dart';

class AlbumDetailScreen extends StatelessWidget {
  final Album album;
  final String artistName;

  const AlbumDetailScreen({super.key, required this.album, required this.artistName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(album.title)),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(album.imageUrl, width: 200, height: 200, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 16),
          Text(album.title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          Text('$artistName • ${album.releaseYear}', style: const TextStyle(color: Colors.grey, fontSize: 16)),
          const SizedBox(height: 8),
          Text('${album.songs.length} Tracks available to inspect', style: const TextStyle(fontSize: 13, color: Colors.green)),
          const Divider(height: 32, indent: 16, endIndent: 16),
          
          Expanded(
            child: ListView.builder(
              itemCount: album.songs.length,
              itemBuilder: (context, idx) {
                final song = album.songs[idx];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green.withOpacity(0.1),
                    child: Text('${song.trackNumber}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  ),
                  title: Text(song.title, style: const TextStyle(fontWeight: FontWeight.w500)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(song.duration, style: const TextStyle(color: Colors.grey)),
                      const SizedBox(width: 8),
                      const Icon(Icons.play_circle_outline, color: Colors.grey, size: 20),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}