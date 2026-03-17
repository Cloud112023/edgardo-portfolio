enum Category { popular, top_rated, upcoming }

class Movie {
  const Movie({
    required this.id,
    // required this.title,
    // required this.image,
    // required this.backdrop,
  });

  final int id;
  // final String title;
  // final String image;
  // final String backdrop;

  //image poster
  // String get imageUrl(String image) => 'https://image.tmdb.org/t/p/w500$image';

  String getImage(String image) {
    return image == 'backdrop_path'
        ? 'https://image.tmdb.org/t/p/w700$image'
        : 'https://image.tmdb.org/t/p/w500$image';
  }

  //
}
