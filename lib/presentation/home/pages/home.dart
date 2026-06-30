import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:spotify/common/widget/custom_appbar.dart';
import 'package:spotify/helpers/is_dark_mode.dart';
import 'package:spotify/presentation/home/pages/play_list.dart';
import 'package:spotify/presentation/home/widgets/home_top_card.dart';
import 'package:spotify/presentation/home/widgets/news_songs.dart';
import 'package:spotify/presentation/home/widgets/play_list.dart';
import 'package:spotify/presentation/profile/pages/profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        back: false,
        action: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          },
          icon: Icon(
            Icons.person,
            color: context.isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: SvgPicture.asset(
            'assets/vectors/spotify_logo.svg',
            height: 45,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Gap(20),
              HomeTopCard(),
              Gap(20),
              tabs(tabController, context),
              Gap(20),
              SizedBox(
                height: 260,
                child: TabBarView(
                  controller: tabController,
                  children: [
                    NewsSongs(),
                    Container(),
                    Container(),
                    Container(),
                  ],
                ),
              ),
              Gap(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Play List',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PlayListPage()),
                      );
                    },
                    child: Text(
                      'See More',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              PlayList(isLimited: true),
            ],
          ),
        ),
      ),
    );
  }
}

Widget tabs(TabController? tabController, BuildContext context) {
  return TabBar(
    controller: tabController,
    labelColor: context.isDarkMode ? Colors.white : Colors.black,
    isScrollable: true,
    indicatorSize: TabBarIndicatorSize.tab,
    indicatorColor: Colors.green,
    labelPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    dividerColor: context.isDarkMode ? Colors.black : Colors.white,

    tabs: [
      Text('News', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      Text(
        'Videos',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      Text(
        'Artists',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      Text(
        'Podcasts',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ],
  );
}
