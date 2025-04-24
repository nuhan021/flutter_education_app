import 'package:flutter/material.dart';

import '../../../../../core/resources/colours.dart';
import '../all.dart';

class Trending extends StatefulWidget {
  const Trending({super.key});

  @override
  State<Trending> createState() => _TrendingState();
}

class _TrendingState extends State<Trending>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 6, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: TabBar(
            controller: _tabController,
            tabAlignment: TabAlignment.start,
            isScrollable: true,
            labelColor: Colours.secondary,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colours.secondary.withOpacity(0.1),
            ),

            indicatorSize: TabBarIndicatorSize.tab,
            indicatorWeight: 1,
            indicatorAnimation: TabIndicatorAnimation.elastic,
            labelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            splashBorderRadius: BorderRadius.circular(10),
            dividerColor: Colors.transparent,
            unselectedLabelStyle: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'English'),
              Tab(text: 'Maths'),
              Tab(text: 'Chemistry'),
              Tab(text: 'Physics'),
              Tab(text: 'Bangla'),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Expanded(
          child: TabBarView(controller: _tabController, children: [
            All(),
            All(),
            All(),
            All(),
            All(),
            All(),
          ]),
        ),
      ],
    );
  }
}
