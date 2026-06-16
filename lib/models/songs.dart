class Song {
  final String id;
  final String title;
  final String duration; // Format: "MM:SS"
  final int trackNumber;

  Song({
    required this.id,
    required this.title,
    required this.duration,
    required this.trackNumber,
  });
}