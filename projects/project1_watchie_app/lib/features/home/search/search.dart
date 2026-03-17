import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watchie_app/core/widgets/search_screen/search_item.dart';
import 'package:watchie_app/data/models/movie.dart';
import 'package:watchie_app/provider/search_item_provider.dart';
import 'package:watchie_app/provider/search_movie_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  TextEditingController movieName = TextEditingController();
  String searchQuery = '';

  @override
  void dispose() {
    movieName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final movieList = ref.watch(searchMoviesDetailsProvider(searchQuery));

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: movieName,
                      style: TextStyle(color: Colors.white),
                      keyboardType: TextInputType.name,
                      maxLength: 50,
                      decoration: InputDecoration(
                        labelText: 'Search',
                        labelStyle: TextStyle(color: Colors.white),

                        filled: true,
                        fillColor: Colors.grey[900],
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      if (movieName.text.trim().isEmpty) return;
                      setState(() {
                        searchQuery = movieName.text;
                      });
                    },
                    child: Icon(
                      Icons.search,
                      color: Colors.white,
                      size: 50,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 1,
              color: Colors.white,
            ),

            //Result of Search
            Expanded(
              child: movieList.when(
                error: (error, stackTrace) => Text('Error $error'),
                loading: () => Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: CircularProgressIndicator(
                      color: Colors.red,
                    ),
                  ),
                ),
                data: (movie) => ListView.builder(
                  itemCount: movie.length,
                  itemBuilder: (context, index) => SearchItem(
                    movieID: movie[index]['id'],
                    posterPath: movie[index]['poster_path'],
                    movieTitle: movie[index]['title'],
                    overview: movie[index]['overview'],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
