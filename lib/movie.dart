class Movie {
  String title;
  String studio;
  String rating;

  Movie(this.title, this.studio, [this.rating = 'PG']);

  static List<Movie> getPG(List<Movie> movies) {
    return movies.where((movie) => movie.rating.contains('PG')).toList();
  }
}
