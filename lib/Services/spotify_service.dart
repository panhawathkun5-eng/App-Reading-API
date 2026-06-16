import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/artists.dart';
import '../models/albums.dart';
import '../models/songs.dart';

class SpotifyService {
  // Hardcoded iTunes Artist IDs for the 5 target groups
  final Map<String, String> _artistIdMap = {
    'The Beatles': '136975',
    'Queen': '3296287',
    'Pink Floyd': '487143',
    'Led Zeppelin': '994656',
    'Nirvana': '112018',
  };

  // Profile fallbacks in case image arrays fail
  final Map<String, String> _artistImages = {
    'The Beatles': 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fd/The_Beatles_1967.jpg/960px-The_Beatles_1967.jpg',
    'Queen': 'https://static.tvtropes.org/pmwiki/pub/images/the_game_tour_in_japan_photo_session.jpg',
    'Pink Floyd': 'https://cdn.artphotolimited.com/images/652574abbd40b862c676a918/300x300/pink-floyd-legende-du-rock.jpg',
    'Led Zeppelin': 'https://lh6.googleusercontent.com/proxy/tWs6PhgqK_Mftsw1VV1b9jF2jGJzp4frp_vfksKBy9jnuWDh2u2ky2a0UYlU6nNC_oaOk3RJA3nQ1GuhdNZRIQ177uhNaA1VrOjwtOOhwB2L6Iq1VOnXKlM',
    'Nirvana': 'https://cdn.artphotolimited.com/images/652574abbd40b862c676a918/300x300/icones-grunge-nirvana-en1991.jpg',
  };

  Future<List<Artist>> getFiveArtists() async {
    List<Artist> compiledArtists = [];

    for (var entry in _artistIdMap.entries) {
      String bandName = entry.key;
      String iTunesId = entry.value;

      try {
        final albumResponse = await http.get(Uri.parse(
            'https://itunes.apple.com/lookup?id=$iTunesId&entity=album&limit=3'));

        if (albumResponse.statusCode == 200) {
          final data = json.decode(albumResponse.body);
          final List<dynamic> results = data['results'];

          if (results.length > 1) {
            final artistMeta = results[0];
            List<Album> liveAlbums = [];

            for (int i = 1; i < results.length; i++) {
              final albumJson = results[i];
              String albumId = albumJson['collectionId'].toString();
              List<Song> liveSongs = await _fetchTracksForAlbum(albumId);

              liveAlbums.add(Album(
                id: albumId,
                title: albumJson['collectionName'] ?? 'Classic Collection',
                releaseYear: (albumJson['releaseDate'] ?? '1970').toString().split('-')[0],
                imageUrl: albumJson['artworkUrl100']?.replaceAll('100x100bb', '400x400bb') ?? 'https://placehold.co/300',
                songs: liveSongs,
              ));
            }

            compiledArtists.add(Artist(
              id: iTunesId,
              name: bandName,
              genres: [artistMeta['primaryGenreName'] ?? 'Rock'],
              popularity: 92, 
              imageUrl: _artistImages[bandName]!,
              followers: 35000000,
              description: ' ',
              albums: liveAlbums,
            ));
          }
        }
      } catch (e) {
        print('Error parsing data for $bandName: $e');
      }
    }
    return compiledArtists;
  }

  Future<List<Song>> _fetchTracksForAlbum(String albumId) async {
    List<Song> songs = [];
    try {
      final response = await http.get(Uri.parse(
          'https://itunes.apple.com/lookup?id=$albumId&entity=song'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> results = data['results'];

        for (int i = 1; i < results.length; i++) {
          final trackJson = results[i];
          if (trackJson['wrapperType'] == 'track') {
            int durationMs = trackJson['trackTimeMillis'] ?? 0;
            String formattedDuration = '${(durationMs ~/ 60000)}:${((durationMs % 60000) ~/ 1000).toString().padLeft(2, '0')}';

            songs.add(Song(
              id: trackJson['trackId'].toString(),
              title: trackJson['trackName'] ?? 'Unknown Track',
              duration: formattedDuration,
              trackNumber: trackJson['trackNumber'] ?? i,
            ));
          }
        }
      }
    } catch (e) {
      print('Error fetching songs for album $albumId: $e');
    }
    return songs;
  }

  // Quick fallback filtering layout for the Search Screen
  List<Artist> searchArtists(String query, List<Artist> livePool) {
  if (query.isEmpty) return [];
  return livePool
      .where((artist) =>
          artist.name.toLowerCase().contains(query.toLowerCase()) ||
          artist.genres.any((g) => g.toLowerCase().contains(query.toLowerCase())))
      .toList();
}
}