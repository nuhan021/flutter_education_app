import 'package:flutter/material.dart';

class CustomReelsCart extends StatelessWidget {
  const CustomReelsCart({super.key, required this.title, required this.image});

  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: Colors.black.withOpacity(0.4), // Dark tone
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 5,),

                Row(
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundImage: NetworkImage(
                        'https://st4.depositphotos.com/12985790/23091/i/450/depositphotos_230914334-stock-photo-portrait-smiling-businesswoman-eyeglasses-workplace.jpg',
                      ),
                      backgroundColor: Colors.transparent, // optional: for no border
                    ),

                    const SizedBox(width: 5,),

                    Text('Jessica Roy', style: TextStyle(color: Colors.white, fontSize: 13),)
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
