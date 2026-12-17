enum MovieType { film, series }

class MovieItem {
  final String id;
  final String title;
  final int year;
  final MovieType type;
  final String genre;
  final int rating;
  final bool watched;
  final bool favorite;

  const MovieItem({
    required this.id,
    required this.title,
    required this.year,
    required this.type,
    required this.genre,
    required this.rating,
    required this.watched,
    required this.favorite,
  });

  MovieItem copyWith({
    String? id,
    String? title,
    int? year,
    MovieType? type,
    String? genre,
    int? rating,
    bool? watched,
    bool? favorite,
  }) {
    return MovieItem(
      id: id ?? this.id,
      title: title ?? this.title,
      year: year ?? this.year,
      type: type ?? this.type,
      genre: genre ?? this.genre,
      rating: rating ?? this.rating,
      watched: watched ?? this.watched,
      favorite: favorite ?? this.favorite,
    );
  }
}