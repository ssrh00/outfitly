
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/app_colors.dart';
import 'profile_screen.dart';
import '../providers/clothing_provider.dart';


class HomeScreen extends StatefulWidget {

  final ValueChanged<int> onNavigate;

  const HomeScreen({
    super.key,
    required this.onNavigate,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {

    // listen to ClothingProvider
    // dashboard updates whenever clothing data changes
    final clothingProvider = context.watch<ClothingProvider>();

    // get the total number of clothing
    final totalClothing = clothingProvider.totalClothing;

    return Scaffold(

      // main dashboard
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [

                      Text(
                        'OUTFITLY',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          color: AppColors.darkBrown,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        'Your style, your wardrobe.',
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),

                  // profile pic
                  GestureDetector(
                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfileScreen(),
                        ),
                      );

                    },

                    child: CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.lightBeige,
                      child: Icon(
                        Icons.person_outline,
                        color: AppColors.darkBrown,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                'Hello, Fashion Lover!',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Let’s plan something stylish today.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.secondaryText,
                ),
              ),

              const SizedBox(height: 25),

              // wardrobe statistics
              Row(
                children: [

                  Expanded(
                    child: _buildStatCard(
                      'Clothing',
                      totalClothing.toString(),
                      Icons.checkroom,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _buildStatCard(
                      'Outfits',
                      '0',
                      Icons.style,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [

                  Text(
                    "Today's Outfit",
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),

                  Text(
                    'View all',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  color: AppColors.lightBeige,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: const [

                    Icon(
                      Icons.checkroom_outlined,
                      size: 55,
                      color: AppColors.accent,
                    ),

                    SizedBox(height: 12),

                    Text(
                      'No outfit planned yet',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBrown,
                      ),
                    ),

                    SizedBox(height: 6),

                    Text(
                      'Create your first outfit and plan your look!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Quick Access',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 15),

              // quick access button
              Row(
                children: [

                  // my wardrobe button
                  Expanded(
                    child: _buildQuickButton(
                      'My Wardrobe',
                      Icons.checkroom,
                      () {
                        widget.onNavigate(1);
                      }
                    ),
                  ),

                  const SizedBox(width: 12),

                  // create outfit button
                  Expanded(
                    child: _buildQuickButton(
                      'Create Outfit',
                      Icons.add_circle_outline,
                      () {
                        widget.onNavigate(2);
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
  ) {

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Icon(
            icon,
            color: AppColors.accent,
            size: 25,
          ),

          const SizedBox(height: 12),

          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBrown,
            ),
          ),

          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickButton(
    String title,
    IconData icon,
    VoidCallback onPressed,
  ) {

    return ElevatedButton(
      onPressed: onPressed,

      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.darkBrown,
        elevation: 0,

        padding: const EdgeInsets.symmetric(
          vertical: 18,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),

      child: Column(
        children: [

          Icon(
            icon,
            size: 25,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
