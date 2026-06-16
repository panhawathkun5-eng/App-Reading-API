import 'package:flutter/material.dart';
import '../models/artists.dart';
import 'album_detail_screen.dart';

class DetailScreen extends StatelessWidget {
  final Artist artist;
  const DetailScreen({super.key, required this.artist});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(artist.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(artist.imageUrl, width: double.infinity, height: 260, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(artist.name, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('${(artist.followers / 1000000).toStringAsFixed(1)}M Followers • Popularity: ${artist.popularity}/100', style: const TextStyle(color: Colors.grey)),
                  const Divider(height: 32),
                  
                  // Discography Section Label
                  const Text('Discography (Albums)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  
                  // Horizontal Album List
                  artist.albums.isEmpty 
                    ? const Text('No albums documented yet.', style: TextStyle(fontStyle: FontStyle.italic))
                    : SizedBox(
                        height: 170,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: artist.albums.length,
                          itemBuilder: (context, idx) {
                            final album = artist.albums[idx];
                            return GestureDetector(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => AlbumDetailScreen(album: album, artistName: artist.name)),
                              ),
                              child: Container(
                                width: 120,
                                margin: const EdgeInsets.only(right: 14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(album.imageUrl, width: 120, height: 110, fit: BoxFit.cover),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(album.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                                    Text(album.releaseYear, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  
                  const Divider(height: 32),
                  const Text('Biography', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(artist.description, style: const TextStyle(fontSize: 15, height: 1.4)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}