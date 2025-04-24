import 'package:flutter/material.dart';
import 'package:new_flutter_interview/core/resources/colours.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.arrow_circle_left_outlined),
                        const SizedBox(width: 5,),
                        Text('Back', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),),
                      ],
                    ),
            
                    Icon(Icons.settings_outlined),
                  ],
                ),
            
                CircleAvatar(
                  backgroundColor: Colors.transparent,
                  radius: 30,
                  backgroundImage: NetworkImage(
                    'https://st4.depositphotos.com/12985790/23091/i/450/depositphotos_230914334-stock-photo-portrait-smiling-businesswoman-eyeglasses-workplace.jpg',
                  ),
                ),
                Text('Jessica Roy', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                const SizedBox(height: 10,),
                Text('Joined Since - Jsn 2024', style: TextStyle(fontSize: 12,),),
            
            
                const SizedBox(height: 40,),
            
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          border: Border(
                            right: BorderSide(color: Colors.grey)
                          )
                        ),
                        child: Column(
                          children: [
                            Text('05', style: TextStyle(fontWeight: FontWeight.bold),),
                            Text('In Progress')
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          border: Border(
                            right: BorderSide(color: Colors.grey)
                          )
                        ),
                        child: Column(
                          children: [
                            Text('05', style: TextStyle(fontWeight: FontWeight.bold),),
                            Text('In Progress')
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 60,

                        child: Column(
                          children: [
                            Text('05', style: TextStyle(fontWeight: FontWeight.bold),),
                            Text('In Progress')
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
            const SizedBox(height: 20,),
                Container(
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  child: Text('My Courses', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                ),
            
                const SizedBox(height: 20,),
            
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('English Tenses', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),),
                          Text('32 min ago', style: TextStyle(fontSize: 12, color: Colors.grey),)
                        ],
                      ),
                      const SizedBox(height: 10,),
                      Text('Level-Intermediate', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),),
                      const SizedBox(height: 10,),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundImage: NetworkImage(
                              'https://st4.depositphotos.com/12985790/23091/i/450/depositphotos_230914334-stock-photo-portrait-smiling-businesswoman-eyeglasses-workplace.jpg',
                            ),
                            backgroundColor: Colors.transparent,
                          ),
                          const SizedBox(width: 10,),
                          Text('Jessica Roy', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),
                        ],
                      ),
            
                      const SizedBox(height: 20,),
            
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colours.secondary,
                                  borderRadius: BorderRadius.circular(15)
                                ),
                                child: Text('Get Back To It', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                              ),
                            ),
                          ),Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colours.secondary,
                                  borderRadius: BorderRadius.circular(15)
                                ),
                                child: Text('Get Back To It', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
            
            
                const SizedBox(height: 20,),
            
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('English Tenses', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),),
                          Text('32 min ago', style: TextStyle(fontSize: 12, color: Colors.grey),)
                        ],
                      ),
                      const SizedBox(height: 10,),
                      Text('Level-Intermediate', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),),
                      const SizedBox(height: 10,),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundImage: NetworkImage(
                              'https://st4.depositphotos.com/12985790/23091/i/450/depositphotos_230914334-stock-photo-portrait-smiling-businesswoman-eyeglasses-workplace.jpg',
                            ),
                            backgroundColor: Colors.transparent,
                          ),
                          const SizedBox(width: 10,),
                          Text('Jessica Roy', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),
                        ],
                      ),
            
                      const SizedBox(height: 20,),
            
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: Colours.secondary,
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                child: Text('Get Back To It', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                              ),
                            ),
                          ),Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: Colours.secondary,
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                child: Text('Get Back To It', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                              ),
                            ),
                          )
                        ],
                      )
                    ],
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
