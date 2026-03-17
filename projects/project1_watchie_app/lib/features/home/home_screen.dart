import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watchie_app/core/constant/constant.dart';
import 'package:watchie_app/core/widgets/home_screen/elevated_button.dart';
import 'package:watchie_app/core/widgets/home_screen/hero_image.dart';
import 'package:watchie_app/core/widgets/home_screen/future_builder.dart';
import 'package:http/http.dart' as http;
import 'package:watchie_app/features/home/search/search.dart';
import 'package:watchie_app/network/network_helper.dart';
import 'package:watchie_app/data/models/movie.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late Future<Map<String, dynamic>> popularMovies;
  late Future<Map<String, dynamic>> topRatedMovies;
  late Future<Map<String, dynamic>> upcomingMovies;
  String heroImage = '';

  @override
  void initState() {
    super.initState();
    popularMovies = getPopularMovies();
    topRatedMovies = NetworkHelper.getMovieByCategory(Category.top_rated.name);
    upcomingMovies = NetworkHelper.getMovieByCategory(Category.upcoming.name);
  }

  Future<Map<String, dynamic>> getPopularMovies() async {
    final String key = await ApiKey.getApiKey();
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/popular?api_key=$key',
    );

    final response = await http.get(url);
    if (response.statusCode >= 400) {
      throw Exception('Failed to load movies: ${response.statusCode}');
    }
    final data = jsonDecode(response.body);

    if (data == null) {
      print('no data');
    }

    setState(() {
      heroImage = data['results'][0]['backdrop_path'];
    });

    return data;
  }

  @override
  Widget build(BuildContext context) {
    Widget heroContent = heroImage.isEmpty
        ? Center(
            child: CircularProgressIndicator(),
          )
        : HeroImage(imageURL: heroImage);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 100, 176, 149),
        flexibleSpace: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Row(
              children: [
                Image.asset(
                  'images/w.png',
                  height: 30,
                ),
                SizedBox(
                  width: 15,
                ),
                Text(
                  'Home',
                  style: kH3Text,
                ),

                Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (ctx) => SearchScreen()),
                    );
                  },
                  child: Icon(
                    Icons.search,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 100, 176, 149),
              const Color.fromARGB(255, 61, 98, 85),
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kSizeHeight10,
              //hero
              heroContent,
              //future builder here
              FutureBuilderWidget(
                popularMovies: popularMovies,
                title: 'Popular',
              ),

              FutureBuilderWidget(
                popularMovies: topRatedMovies,
                title: 'Top Rated',
              ),

              FutureBuilderWidget(
                popularMovies: upcomingMovies,
                title: 'Upcoming',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
