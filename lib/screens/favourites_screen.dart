
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() =>
      _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {

  String selectedCategory = 'Clothing';

  // temp fav data (outfits, clothing)
  final List<Map<String, String>> favouriteClothing = [];
  final List<Map<String, String>> favouriteOutfits = [];

  @override
  Widget build(BuildContext context) {

    final int totalFavourites =
        favouriteClothing.length + favouriteOutfits.length;

    final List<Map<String, String>> currentItems =
        selectedCategory == 'Clothing'
            ? favouriteClothing
            : favouriteOutfits;

    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'My Favourites',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBrown,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        'Your most-loved styles in one place.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),

                  Container(
                    padding: const EdgeInsets.all(13),

                    decoration: BoxDecoration(
                      color: AppColors.lightBeige,
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: const Icon(
                      Icons.favorite,
                      color: AppColors.darkBrown,
                      size: 24,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // total fav card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: AppColors.lightBeige,
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Row(
                  children: [

                    Container(
                      padding: const EdgeInsets.all(13),

                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),

                      child: const Icon(
                        Icons.favorite_border,
                        color: AppColors.accent,
                        size: 25,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Text(
                            'Your Collection',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBrown,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            '$totalFavourites favourite items saved',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Browse Favourites',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Expanded(
                    child: _buildCategoryButton('Clothing'),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _buildCategoryButton('Outfits'),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    'Favourite $selectedCategory',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),

                  Text(
                    '${currentItems.length} items',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Expanded(
                child: currentItems.isEmpty
                    ? _buildEmptyState()
                    : GridView.builder(
                        itemCount: currentItems.length,

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),

                        itemBuilder: (context, index) {

                          final item = currentItems[index];

                          return Container(
                            padding: const EdgeInsets.all(15),

                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                const Icon(
                                  Icons.checkroom_outlined,
                                  size: 45,
                                  color: AppColors.accent,
                                ),

                                const SizedBox(height: 12),

                                Text(
                                  item['name'] ?? '',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.darkBrown,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  item['category'] ?? '',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryButton(String category) {

    final bool isSelected = selectedCategory == category;

    return ElevatedButton(
      onPressed: () {

        setState(() {
          selectedCategory = category;
        });
      },

      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected
            ? AppColors.darkBrown
            : AppColors.white,

        foregroundColor: isSelected
            ? AppColors.white
            : AppColors.darkBrown,

        elevation: 0,

        padding: const EdgeInsets.symmetric(
          vertical: 15,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),

      child: Text(
        category,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Container(
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(
              color: AppColors.lightBeige,
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.favorite_border,
              size: 55,
              color: AppColors.accent,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            selectedCategory == 'Clothing'
                ? 'No favourite clothing yet'
                : 'No favourite outfits yet',

            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBrown,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            selectedCategory == 'Clothing'
                ? 'Save your favourite clothing pieces\n'
                    'to find them easily later.'
                : 'Save your favourite outfit combinations\n'
                    'to keep your best looks together.',

            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 13,
              color: AppColors.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
