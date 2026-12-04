
import 'package:flutter/material.dart';

import '../widgets/bottom_nav.dart';

import 'home_screen.dart';
import 'wardrobe_screen.dart';
import 'create_outfit_screen.dart';
import 'outfit_calendar_screen.dart';
import 'favourites_screen.dart';

class MainNavigation extends StatefulWidget {

  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  int currentIndex = 0;

  void _onTabSelected(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    final List<Widget> screens = [

      HomeScreen(
        onNavigate: _onTabSelected,
      ),

      const WardrobeScreen(),

      const CreateOutfitScreen(),

      const OutfitCalendarScreen(),

      const FavouritesScreen(),

    ];

    return Scaffold(

      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigation(
        currentIndex: currentIndex,
        onTap: _onTabSelected,
      ),
    );
  }
}
