import 'songs.dart';

class Album {
  final String id;
  final String title;
  final String releaseYear;
  final String imageUrl;
  final List<Song> songs;

  Album({
    required this.id,
    required this.title,
    required this.releaseYear,
    required this.imageUrl,
    required this.songs,
  });
}