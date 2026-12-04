import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/clothing_model.dart';
import '../models/outfit_model.dart';
import '../providers/clothing_provider.dart';
import '../providers/outfit_provider.dart';
import '../utils/app_colors.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() =>
      _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {

  String selectedCategory = 'Clothing';

  @override
  Widget build(BuildContext context) {

    final clothingProvider = context.watch<ClothingProvider>();
    final outfitProvider = context.watch<OutfitProvider>();

    // retrieve favourite clothing and outfits
    final List<ClothingModel> favouriteClothing =
        clothingProvider.favouriteClothing;

    final List<OutfitModel> favouriteOutfits =
        outfitProvider.favouriteOutfits;

    // calc total favourites
    final int totalFavourites =
        favouriteClothing.length + favouriteOutfits.length;

    final int currentItemsCount =
        selectedCategory == 'Clothing'
            ? favouriteClothing.length
            : favouriteOutfits.length;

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
                    '$currentItemsCount items',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Expanded(
                child: currentItemsCount == 0
                    ? _buildEmptyState()
                    : GridView.builder(

                        itemCount: currentItemsCount,

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),

                        itemBuilder: (context, index) {

                          if (selectedCategory == 'Clothing') {

                            final item = favouriteClothing[index];

                            return _buildClothingFavouriteCard(item);
                          }

                          final outfit = favouriteOutfits[index];

                          return _buildOutfitFavouriteCard(outfit);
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

  // fav clothing card
  Widget _buildClothingFavouriteCard(ClothingModel item) {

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
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.darkBrown,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            item.category,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.secondaryText,
            ),
          ),

          //rRemove from fav
          IconButton(
            onPressed: () {
              context.read<ClothingProvider>()
                  .toggleFavourite(item.id);
            },

            icon: const Icon(
              Icons.favorite,
              color: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }

  // fav outfit card
  Widget _buildOutfitFavouriteCard(OutfitModel outfit) {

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
            Icons.style_outlined,
            size: 45,
            color: AppColors.accent,
          ),

          const SizedBox(height: 12),

          Text(
            outfit.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.darkBrown,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            '${outfit.clothingIds.length} clothing items',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.secondaryText,
            ),
          ),

          // remove from fav
          IconButton(
            onPressed: () {
              context.read<OutfitProvider>()
                  .toggleFavourite(outfit.id);
            },

            icon: const Icon(
              Icons.favorite,
              color: Colors.redAccent,
            ),
          ),
        ],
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
