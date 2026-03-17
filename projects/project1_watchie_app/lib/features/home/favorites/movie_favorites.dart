import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watchie_app/network/firebase.dart';
import 'package:watchie_app/provider/favorite_movie_provider.dart';
import 'package:watchie_app/provider/show_favorite_provider.dart';

class MovieFavorites extends ConsumerStatefulWidget {
  const MovieFavorites({super.key});

  @override
  ConsumerState<MovieFavorites> createState() => _MovieFavoritesState();
}

class _MovieFavoritesState extends ConsumerState<MovieFavorites> {
  _removeItem(int id, int index) {
    final notifier = ref.read(favoriteMovieProvider.notifier);

    print(index);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        content: Text('Remove favorite'),
        duration: Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            notifier.insertIndexAt(id, index);
            FirebaseNetWork.passData(id);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final listOfID = ref.watch(favoriteMovieProvider);

    final favoriteMovies = ref.watch(showFavoritesProvider(listOfID));

    return Scaffold(
      appBar: AppBar(
        title: Text('Favorites'),
      ),
      body: favoriteMovies.when(
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Text('Error $error'),
        data: (data) {
          return Center(
            child: CarouselSlider(
              items: data
                  .map(
                    (movie) => GestureDetector(
                      onVerticalDragEnd: (details) {
                        if (details.primaryVelocity! < 0) {
                          //get index
                          final currentList = ref.read(favoriteMovieProvider);
                          final index = currentList.indexOf(movie['id']);

                          //removeItem in provider
                          ref
                              .read(favoriteMovieProvider.notifier)
                              .checkFavoriteMovie(movie['id']);

                          _removeItem(movie['id'], index);
                        }
                        if (details.primaryVelocity! > 0) {
                          print('remove');
                        }
                      },
                      child: Container(
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.amber,
                        ),
                        clipBehavior: Clip.hardEdge,

                        child: movie['backdrop_path'] == null
                            ? Icon(
                                Icons.movie,
                                size: 400,
                              )
                            : Image.network(
                                'https://image.tmdb.org/t/p/w780${movie['backdrop_path']}',
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  )
                  .toList(),
              options: CarouselOptions(
                height: 500,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 10),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                enlargeCenterPage: true,
                aspectRatio: 16 / 9,
                viewportFraction: 0.8,
              ),
            ),
          );
        },
      ),
    );
  }
}
