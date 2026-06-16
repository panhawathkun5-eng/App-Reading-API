import 'albums.dart';

class Artist {
  final String id;
  final String name;
  final List<String> genres;
  final int popularity;
  final String imageUrl;
  final int followers;
  final String description;
  final List<Album> albums; // New Relationship Link

  Artist({
    required this.id,
    required this.name,
    required this.genres,
    required this.popularity,
    required this.imageUrl,
    required this.followers,
    required this.description,
    required this.albums,
  });
}