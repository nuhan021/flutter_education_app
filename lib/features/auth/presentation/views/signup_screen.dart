import 'package:flutter/material.dart';

import '../../../../core/resources/colours.dart';
import '../../../../core/resources/media_res.dart';
import '../tabs/student_signup.dart';
import '../tabs/teacher_signup.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  static const routeName = '/sign-up';

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> with SingleTickerProviderStateMixin  {
  final gap20 = SizedBox(height: 20);
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          // company banner
          Container(
            height: 230,
            decoration: BoxDecoration(
              color: Colours.primary,
              image: DecorationImage(image: AssetImage(MediaRes.bannerImage,), fit: BoxFit.cover),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
          ),

          gap20,

          Text('Create Account', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),

          const SizedBox(height: 10,),

          // tab bar tabs
          TabBar(
            controller: _tabController,
            tabAlignment: TabAlignment.center,
            labelColor: Colours.primary,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: Colours.primary,
            tabs: [
              Tab(text: 'Student', ),
              Tab(text: 'Teacher'),
            ],
          ),

          // tab screens
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                StudentSignup(),
                TeacherSignup(),
              ],
            ),
          )
        ],
      ),
    );
  }
}
