import 'package:flutter/material.dart';
import 'package:watchie_app/features/home/favorites/movie_favorites.dart';

class HeroElevatedButton extends StatelessWidget {
  const HeroElevatedButton({
    super.key,
    required this.icon,
    required this.color,
    this.backgroundColor = Colors.white,
  });

  final IconData icon;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (ctx) => MovieFavorites()),
          );
        },
        icon: Icon(
          icon,
          size: 30,
          color: color,
        ),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: 30,
            vertical: 5,
          ),
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.zero,
          ),
        ),
        label: Text(
          'Play',
          style: TextStyle(
            fontSize: 18,
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
