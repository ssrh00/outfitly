
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'providers/clothing_provider.dart';
import 'providers/outfit_provider.dart';
import 'providers/planner_provider.dart';

void main() {

  runApp(

    MultiProvider(
      providers: [

        // manages clothing data
        ChangeNotifierProvider(
          create: (context) => ClothingProvider()..loadClothing(),
        ),

        // manages saved outfits
        ChangeNotifierProvider(
          create: (context) => OutfitProvider()..loadOutfits(),
        ),

        // load saved calendar plans from SQLite
        ChangeNotifierProvider(
          create: (context) => PlannerProvider()..loadPlans(),
        ),

      ],

      child: const OutfitlyApp(),
    ),
  );
}
