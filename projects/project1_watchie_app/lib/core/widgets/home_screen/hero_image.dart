import 'package:flutter/material.dart';
import 'package:watchie_app/core/constant/constant.dart';
import 'package:watchie_app/core/widgets/home_screen/hero_elevated_button.dart';

class HeroImage extends StatelessWidget {
  const HeroImage({super.key, required this.imageURL});

  final String imageURL;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        height: 450,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            Image.network(
              'https://image.tmdb.org/t/p/w780$imageURL',
              fit: BoxFit.cover,
              height: double.infinity,
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(137, 129, 129, 129),
                      const Color.fromARGB(113, 146, 145, 145),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //loop later sa genre
                          Text(
                            'Heartfelt',
                            style: kH1Text,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Emotion',
                            style: kH1Text,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Tearjerker',
                            style: kH1Text,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Independent',
                            style: kH1Text,
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        HeroElevatedButton(
                          icon: Icons.play_arrow,
                          color: Colors.black,
                        ),
                        HeroElevatedButton(
                          icon: Icons.add,
                          color: Colors.white,
                          backgroundColor: Colors.black,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
