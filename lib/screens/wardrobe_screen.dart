
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/clothing_model.dart';
import '../providers/clothing_provider.dart';
import '../utils/app_colors.dart';
import 'add_clothing_screen.dart';

class WardrobeScreen extends StatefulWidget {
  const WardrobeScreen({super.key});

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {

  final TextEditingController searchController =
      TextEditingController();

  final List<String> categories = [
    'All',
    'Tops',
    'Bottoms',
    'Shoes',
    'Outerwear',
    'Accessories',
  ];

  String selectedCategory = 'All';

  String searchQuery = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final clothingProvider = context.watch<ClothingProvider>();

    final clothingItems = clothingProvider.clothingItems;

    final List<ClothingModel> filteredItems =
        clothingItems.where((item) {

      final matchesCategory =
          selectedCategory == 'All' ||
          item.category == selectedCategory;

      final matchesSearch =
          item.name.toLowerCase().contains(
            searchQuery.toLowerCase(),
          );

      return matchesCategory && matchesSearch;

    }).toList();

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
                        'My Wardrobe',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBrown,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        'Organise your personal collection.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),

                  Container(
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: AppColors.lightBeige,
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Column(
                      children: [

                        const Icon(
                          Icons.checkroom,
                          color: AppColors.darkBrown,
                        ),

                        const SizedBox(height: 4),

                        Text(
                          '${clothingProvider.totalClothing} Items',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBrown,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              TextField(
                controller: searchController,

                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },

                decoration: InputDecoration(
                  hintText: 'Search your clothes...',

                  hintStyle: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 13,
                  ),

                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.accent,
                  ),

                  suffixIcon: searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close),

                          onPressed: () {
                            searchController.clear();

                            setState(() {
                              searchQuery = '';
                            });
                          },
                        )
                      : null,

                  filled: true,
                  fillColor: AppColors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 42,

                child: ListView.separated(
                  scrollDirection: Axis.horizontal,

                  itemCount: categories.length,

                  separatorBuilder: (context, index) {
                    return const SizedBox(width: 8);
                  },

                  itemBuilder: (context, index) {

                    final category = categories[index];

                    final isSelected =
                        selectedCategory == category;

                    return ChoiceChip(
                      label: Text(category),

                      selected: isSelected,

                      onSelected: (selected) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },

                      selectedColor: AppColors.darkBrown,

                      backgroundColor: AppColors.white,

                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.white
                            : AppColors.darkBrown,

                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),

                      side: BorderSide.none,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    'My Collection',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),

                  Text(
                    '${filteredItems.length} items',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Expanded(
                child: filteredItems.isEmpty
                    ? _buildEmptyState(
                        clothingItems.isEmpty,
                      )
                    : GridView.builder(

                        itemCount: filteredItems.length,

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),

                        itemBuilder: (context, index) {

                          final item = filteredItems[index];

                          return _buildClothingCard(item);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),

      // add clothing button
      floatingActionButton: FloatingActionButton.extended(

        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const AddClothingScreen(),
            ),
          );
        },

        backgroundColor: AppColors.darkBrown,
        foregroundColor: AppColors.white,

        icon: const Icon(Icons.add),

        label: const Text('Add Clothing'),
      ),
    );
  }

  Widget _buildClothingCard(ClothingModel item) {

    return Container(
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const Icon(
            Icons.checkroom,
            size: 45,
            color: AppColors.accent,
          ),

          const SizedBox(height: 10),

          // clothing name
          Text(
            item.name,

            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.darkBrown,
            ),
          ),

          const SizedBox(height: 4),

          // clothing category
          Text(
            item.category,

            style: const TextStyle(
              fontSize: 12,
              color: AppColors.secondaryText,
            ),
          ),

          const SizedBox(height: 4),

          // clothing colour & style
          Text(
            '${item.colour} • ${item.style}',

            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 10,
              color: AppColors.secondaryText,
            ),
          ),

          const SizedBox(height: 5),

          // fav & delete button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // fav button
              IconButton(
                visualDensity: VisualDensity.compact,

                icon: Icon(
                  item.isFavourite
                      ? Icons.favorite
                      : Icons.favorite_border,

                  color: item.isFavourite
                      ? Colors.redAccent
                      : AppColors.secondaryText,

                  size: 20,
                ),

                onPressed: () {
                  context.read<ClothingProvider>()
                      .toggleFavourite(item.id);
                },
              ),

              // delete button
              IconButton(
                visualDensity: VisualDensity.compact,

                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.redAccent,
                  size: 20,
                ),

                onPressed: () {
                  _confirmDelete(item);
                },
              ),
            ],
          ),
                  ],
                ),
              );
            }

  void _confirmDelete(ClothingModel item) {

    showDialog(
      context: context,

      builder: (dialogContext) {

        return AlertDialog(
          title: const Text('Delete Clothing?'),

          content: Text(
            'Are you sure you want to delete "${item.name}"?',
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text('Cancel'),
            ),

            TextButton(
              onPressed: () {

                // delete clothing through Provider
                context.read<ClothingProvider>()
                    .deleteClothing(item.id);

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Clothing deleted successfully.'),
                  ),
                );
              },

              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildEmptyState(bool isWardrobeEmpty) {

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
              Icons.checkroom_outlined,
              size: 55,
              color: AppColors.accent,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            isWardrobeEmpty
                ? 'Your wardrobe is empty'
                : 'No clothing found',

            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBrown,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            isWardrobeEmpty
                ? 'Start adding your favourite clothes\n'
                    'to build your digital wardrobe.'
                : 'Try another search or select a different category.',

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
