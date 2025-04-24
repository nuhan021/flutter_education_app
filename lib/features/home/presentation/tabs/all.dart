import 'package:flutter/material.dart';
import 'package:new_flutter_interview/core/resources/media_res.dart';
import 'package:new_flutter_interview/features/home/presentation/widgets/custom_reels_cart.dart';

class All extends StatelessWidget {
  All({super.key});

  final data = [
    {"title": "Vocabulary 101", "img": MediaRes.vectorImg1},
    {"title": "English Listening", "img": MediaRes.vectorImg2},
    {"title": "Trigonometry Basic", "img": MediaRes.vectorImg3},
    {"title": "Geometry Advance", "img": MediaRes.vectorImg4},
    {"title": "Vocabulary 101", "img": MediaRes.vectorImg1},
    {"title": "English Listening", "img": MediaRes.vectorImg2},
    {"title": "Trigonometry Basic", "img": MediaRes.vectorImg3},
    {"title": "Geometry Advance", "img": MediaRes.vectorImg4},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 189 / 268,
        ),
        itemCount: data.length,
        itemBuilder: (context, index) {
          return CustomReelsCart(title: data[index]['title']!, image: data[index]['img']!);
        },
      ),
    );
  }
}
