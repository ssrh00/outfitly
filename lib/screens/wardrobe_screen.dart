
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'add_clothing_screen.dart';

class WardrobeScreen extends StatefulWidget {
  const WardrobeScreen({super.key});

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {

  // clothing search bar
  final TextEditingController searchController =
      TextEditingController();

  // clothing categories
  final List<String> categories = [
    'All',
    'Tops',
    'Bottoms',
    'Shoes',
    'Outerwear',
    'Accessories',
  ];

  // selected category.
  String selectedCategory = 'All';

  String searchQuery = '';

  final List<Map<String, String>> clothingItems = [];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    // filter clothing based on category and search
    final filteredItems = clothingItems.where((item) {

      final matchesCategory =
          selectedCategory == 'All' ||
          item['category'] == selectedCategory;

      final matchesSearch =
          item['name']!
              .toLowerCase()
              .contains(searchQuery.toLowerCase());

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

                  // total clothing count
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
                          '${clothingItems.length} Items',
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
                    ? _buildEmptyState()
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

                          return Container(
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

                                Text(
                                  item['name']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.darkBrown,
                                  ),
                                ),

                                Text(
                                  item['category']!,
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

      // add clothing button
      floatingActionButton: FloatingActionButton.extended(

        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddClothingScreen(),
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
              Icons.checkroom_outlined,
              size: 55,
              color: AppColors.accent,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Your wardrobe is empty',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBrown,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Start adding your favourite clothes\n'
            'to build your digital wardrobe.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
