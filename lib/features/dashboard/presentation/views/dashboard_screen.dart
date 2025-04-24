import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:new_flutter_interview/features/home/presentation/views/home_screen.dart';
import 'package:new_flutter_interview/features/idea/presentation/views/idea_screen.dart';
import 'package:new_flutter_interview/features/reels/data/datasources/remote/video_datasource.dart';
import 'package:new_flutter_interview/features/reels/presentation/cubit/video_cubit.dart';
import 'package:new_flutter_interview/features/reels/presentation/views/reels_screen.dart';
import 'package:new_flutter_interview/features/user/presentation/views/user_screen.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../../../core/resources/colours.dart';

class DashboardScreen extends StatefulWidget {
  DashboardScreen({super.key});

  static const routeName = '/dashboard';

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final PersistentTabController _controller = PersistentTabController(
    initialIndex: 0,
  );

  List<Widget> _buildScreens() {
    return [
      HomeScreen(),
      BlocProvider(
        create: (context) => VideoCubit(VideoDatasource()),
        child: ReelsScreen(),
      ),
      IdeaScreen(),
      Placeholder(),
      UserScreen(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems(int currentIndex) {
    return [
      PersistentBottomNavBarItem(
        icon:
            currentIndex == 0
                ? const Icon(IconlyBold.home)
                : const Icon(IconlyLight.home),
        title: 'Home',
        activeColorPrimary: Colours.secondary,
        inactiveColorPrimary: Colors.grey,
      ),

      PersistentBottomNavBarItem(
        icon:
            currentIndex == 1
                ? const Icon(IconlyBold.play)
                : const Icon(IconlyLight.play),
        title: 'Reels',
        activeColorPrimary: Colours.secondary,
        inactiveColorPrimary: Colors.grey,
      ),

      PersistentBottomNavBarItem(
        icon:
            currentIndex == 2
                ? const Icon(Icons.lightbulb)
                : const Icon(Icons.lightbulb_outline),
        title: 'Idea',
        activeColorPrimary: Colours.secondary,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon:
            currentIndex == 3
                ? const Icon(Icons.menu_book_rounded)
                : const Icon(Icons.bookmark_outline_rounded),
        title: 'Books',
        activeColorPrimary: Colours.secondary,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon:
            currentIndex == 4
                ? const Icon(Icons.person)
                : const Icon(Icons.person_outline_rounded),
        title: 'User',
        activeColorPrimary: Colours.secondary,
        inactiveColorPrimary: Colors.grey,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setInnerState) {
        _controller.addListener(() {
          setInnerState(() {});
        });
        return PersistentTabView(
          context,
          controller: _controller,
          screens: _buildScreens(),
          items: _navBarsItems(_controller.index),
          decoration: NavBarDecoration(
            borderRadius: BorderRadius.circular(10),
            colorBehindNavBar: Colors.white,
          ),
          animationSettings: const NavBarAnimationSettings(
            screenTransitionAnimation: ScreenTransitionAnimationSettings(
              animateTabTransition: true,
              duration: Duration(milliseconds: 200),
            ),
          ),
          navBarHeight: 50,
          navBarStyle: NavBarStyle.style5,
        );
      },
    );
  }
}
