import 'package:flutter/material.dart';
import 'package:new_flutter_interview/core/resources/colours.dart';

class IdeaScreen extends StatelessWidget {
  const IdeaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20,),
                Row(
                  children: [
                    Icon(Icons.arrow_circle_left_outlined),
                    const SizedBox(width: 5,),
                    Text('Back', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),),

                  ],
                ),
                const SizedBox(height: 30,),
                Text(
                  'Let’s test your understanding!',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
            
                const SizedBox(height: 20),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 40,
                      padding: EdgeInsets.all(10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colours.secondary.withOpacity(0.040),
                      ),
                      child: Text(
                        'Vocabulary',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colours.secondary),
                      ),
                    ),
            
                    SizedBox(
                      child: Row(
                        children: [
                          Icon(Icons.timer_outlined),
                          const SizedBox(width: 5),
                          Text(
                            '23.003',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            
                const SizedBox(height: 40),
            
                Container(
                  alignment: Alignment.center,
                  color: Colours.elevation,
                  child: Text(
                    'Q. My dog is a little __ , especially when around other dogs.',
                    overflow: TextOverflow.clip,
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                ),
            
                const SizedBox(height: 50),
            
                Container(
                  padding: const EdgeInsets.all(10),
                  height: 56,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Scared'),
                      Text('A', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 18),)
                    ],
                  ),
                ),
            
                Container(
                  padding: const EdgeInsets.all(10),
                  height: 56,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Frightening'),
                      Text('B', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 18),)
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colours.secondary)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Timid'),
                      Text('C', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 18),)
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  height: 56,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Concerned'),
                      Text('D', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 18),)
                    ],
                  ),
                ),
            
                const SizedBox(height: 50,),
            
            Container(
              height: 56,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colours.primary,
              ),
            
              child:Text(
                'Next',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
