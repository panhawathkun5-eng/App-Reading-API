import 'package:flutter/material.dart';
import '../services/spotify_service.dart';
import '../models/artists.dart'; // Using your exact file name
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _service = SpotifyService();
  List<Artist> _searchResults = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    setState(() {
      _isLoading = false;
    });
  }

  void _runSearch(String query) {
    setState(() {
      // 2. Pass only 1 argument (query) to match your service function
      if (query.isEmpty) {
        _searchResults = [];
      } else {
        _searchResults = _service.searchArtists(query, []);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Catalog')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              onChanged: _runSearch,
              decoration: const InputDecoration(
                labelText: 'Search artist or music genre...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator(color: Colors.green))
                  : _searchResults.isEmpty
                      ? const Center(child: Text('Type a query or genre to search live data.'))
                      : ListView.builder(
                          itemCount: _searchResults.length,
                          itemBuilder: (context, index) {
                            final artist = _searchResults[index];
                            return ListTile(
                              leading: CircleAvatar(backgroundImage: NetworkImage(artist.imageUrl)),
                              title: Text(artist.name),
                              subtitle: Text(artist.genres.join(', ')),
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => DetailScreen(artist: artist)),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}