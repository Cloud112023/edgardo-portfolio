import 'package:flutter/material.dart';
import 'package:watchie_app/core/constant/constant.dart';
import 'package:watchie_app/core/widgets/home_screen/movie_poster_item.dart';
import 'package:watchie_app/data/models/movie.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watchie_app/provider/favorite_movie_provider.dart';
import 'package:watchie_app/provider/providers.dart';
import 'package:watchie_app/utils/widget_seperator.dart';

class MovieDetails extends ConsumerStatefulWidget {
  const MovieDetails({super.key, required this.movie});

  final Movie movie;

  @override
  ConsumerState<MovieDetails> createState() => _MovieDetailsState();
}

class _MovieDetailsState extends ConsumerState<MovieDetails> {
  late Future<Map<String, dynamic>> movieDetials;
  bool isFavorite = false;
  @override
  void initState() {
    super.initState();
  }

  String formatRuntime(int runtime) {
    final hours = (runtime / 60).toInt();
    final minute = (runtime % 60);

    return '${hours}h ${minute}m';
  }

  @override
  Widget build(BuildContext context) {
    final movieDetails = ref.watch(
      movieDetailsProvider(widget.movie.id.toString()),
    );

    final favorites = ref.watch(favoriteMovieProvider);
    isFavorite = favorites.any((movieId) => movieId == widget.movie.id);

    return movieDetails.when(
      loading: () => Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Text('Error $error'),
      data: (data) {
        final similarMovies = data.movieSimilar['results'] as List;

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 33, 33, 33),
                const Color.fromARGB(255, 1, 70, 51),
              ],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                        height: 450,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(36),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: data.movieDetials['backdrop_path'] == null
                            ? Container(
                                height: 150,
                                color: Colors.grey.shade800,
                                child: const Icon(
                                  Icons.movie,
                                  size: 300,
                                ),
                              )
                            : Stack(
                                children: [
                                  // Image here
                                  Image.network(
                                    height: double.infinity,
                                    widget.movie.getImage(
                                      data.movieDetials['backdrop_path'],
                                    ),
                                    fit: BoxFit.cover,
                                  ),

                                  //Buttons
                                  Positioned(
                                    top: 20,
                                    right: 10,
                                    child: GestureDetector(
                                      onTap: () {
                                        ref
                                            .read(
                                              favoriteMovieProvider.notifier,
                                            )
                                            .checkFavoriteMovie(
                                              widget.movie.id,
                                            );
                                      },
                                      child: isFavorite
                                          ? Icon(
                                              Icons.favorite,
                                              size: 50,
                                              color: const Color.fromARGB(
                                                255,
                                                246,
                                                16,
                                                89,
                                              ),
                                            )
                                          : Icon(
                                              Icons.favorite_border,
                                              size: 50,
                                              color: Colors.white,
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            data.movieDetials['release_date'].split('-')[0],
                            style: kH1Text,
                          ),
                          seperator(),
                          Text(
                            formatRuntime(data.movieDetials['runtime']),
                            style: kH1Text,
                          ),
                          seperator(),
                          Text(
                            'HD',
                            style: kH1Text,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 300,
                                child: Text(
                                  data.movieDetials['title'],
                                  style: kH3Text,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Spacer(),
                              Image.asset(
                                'images/tmdb.png',
                                height: 20,
                              ),
                              SizedBox(width: 10),
                              Text(
                                (data.movieDetials['vote_average'])
                                    .toStringAsFixed(1),
                                style: kMovieDescriptionText,
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text(
                            data.movieDetials['overview'],
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: kMovieDescriptionText,
                          ),

                          //Similar Movies
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 20.0,
                              bottom: 10.0,
                              left: 10.0,
                              right: 20.0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 1,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.white),
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  'Similar',
                                  style: kH2Text,
                                ),
                              ],
                            ),
                          ),
                          GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 20,
                                  crossAxisSpacing: 20,
                                  childAspectRatio: 1.5,
                                ),
                            itemCount: similarMovies.length,
                            itemBuilder: (ctx, index) {
                              final movie = similarMovies[index];
                              return MoviePosterItem(
                                movie: Movie(
                                  id: movie['id'],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
