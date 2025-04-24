import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconly/iconly.dart';
import 'package:new_flutter_interview/core/common/apps/user_provider.dart';
import 'package:new_flutter_interview/core/resources/colours.dart';
import 'package:new_flutter_interview/features/home/presentation/tabs/trending/trending.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final grades = [
    'Primary 1',
    'Primary 2',
    'Primary 3',
    'Primary 4',
    'Primary 5',
    'Primary 6',
    'Form 1',
    'Form 2',
    'Form 3',
    'Form 4',
    'Form 5',
    'Form 6',
  ];

  final hearAbout = [
    'Instagram',
    'Medium',
    'Threads',
    'Friends',
    'School',
    'Teacher',
    'Others',
  ];

  String? _selectedGrade;
  String? _selectedMediam;

  void myDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            insetPadding: EdgeInsets.zero,
            backgroundColor: Colors.transparent,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.white,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // title
                      Text(
                        'Personalizing course according to your profile',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // current school
                      Text(
                        'Current School',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        height: 54,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colours.elevation,
                        ),
                        child: Text(
                          'Diocesan Boys School',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // elective subject
                      Text(
                        'elective subject',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        height: 54,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colours.elevation,
                        ),
                        child: Text(
                          'Diocesan Boys School',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // current grade
                      Text(
                        'Current Grade',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        height: 54,
                        decoration: BoxDecoration(
                          color: Colours.elevation,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _selectedGrade!,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),

                            Icon(Icons.keyboard_arrow_down_sharp),
                          ],
                        ),
                      ),
                      Container(
                        height: 150,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: ListWheelScrollView(
                          itemExtent: 40,
                          diameterRatio: 2,
                          magnification: 1.3,
                          useMagnifier: true,
                          physics: FixedExtentScrollPhysics(),
                          children:
                              grades
                                  .map(
                                    (grade) => Center(
                                      child: Text(
                                        grade,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ), // Adjust font size
                                      ),
                                    ),
                                  )
                                  .toList(),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // hwo did you here about us?
                      Text(
                        'Hwo did you here about us?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        height: 54,
                        decoration: BoxDecoration(
                          color: Colours.elevation,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _selectedMediam!,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),

                            Icon(Icons.keyboard_arrow_down_sharp),
                          ],
                        ),
                      ),
                      Container(
                        height: 150,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: ListWheelScrollView(
                          itemExtent: 40,
                          diameterRatio: 2,
                          magnification: 1.3,
                          useMagnifier: true,
                          physics: FixedExtentScrollPhysics(),
                          children:
                              hearAbout
                                  .map(
                                    (grade) => Center(
                                      child: Text(
                                        grade,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ), // Adjust font size
                                      ),
                                    ),
                                  )
                                  .toList(),
                        ),
                      ),

                      const SizedBox(height: 20),

                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 56,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colours.primary,
                          ),

                          child: Text(
                            'Get Started',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
    );
  }

  @override
  void initState() {
    _selectedGrade = grades.first;
    _selectedMediam = hearAbout.first;
    _tabController = TabController(length: 3, vsync: this);
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    ); // OR immersive, leanBack, etc.
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Future.delayed(Duration(seconds: 2), () => myDialog(context));
    final user = Provider.of<UserProvider>(context, listen: false).user;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      'Learn Through Watching Reels',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Icon(IconlyLight.search),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // tab bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: TabBar(
                controller: _tabController,
                tabAlignment: TabAlignment.fill,
                labelColor: Colours.primary,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorColor: Colours.primary,
                labelStyle: TextStyle(fontWeight: FontWeight.w600),
                unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w400),
                dividerColor: Colors.grey.shade200,
                tabs: [
                  Tab(text: 'Trending'),
                  Tab(text: 'New'),
                  Tab(text: 'Following'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [Trending(), Trending(), Trending()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
