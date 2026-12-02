
import 'package:flutter/material.dart';
import 'package:outfitly/screens/main_nav.dart';

import 'screens/home_screen.dart';
import 'utils/app_theme.dart';

class OutfitlyApp extends StatelessWidget {

  const OutfitlyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      title: 'Outfitly',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      home: const MainNavigation(),

    );
  }
}
