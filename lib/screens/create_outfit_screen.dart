
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class CreateOutfitScreen extends StatefulWidget {
  const CreateOutfitScreen({super.key});

  @override
  State<CreateOutfitScreen> createState() =>
      _CreateOutfitScreenState();
}

class _CreateOutfitScreenState extends State<CreateOutfitScreen> {

  // outfit name
  final TextEditingController outfitNameController =
      TextEditingController();

  // categories
  final List<String> categories = [
    'Top',
    'Bottom',
    'Shoes',
    'Outerwear',
  ];

  final Map<String, String?> selectedItems = {
    'Top': null,
    'Bottom': null,
    'Shoes': null,
    'Outerwear': null,
  };

  @override
  void dispose() {
    outfitNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Create Outfit',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Create Your Look',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Mix and match your favourite clothing pieces.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.secondaryText,
                ),
              ),

              const SizedBox(height: 25),

              // outfit name
              const Text(
                'Outfit Name',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: outfitNameController,

                decoration: InputDecoration(
                  hintText: 'e.g. Casual Weekend Look',
                  prefixIcon: const Icon(
                    Icons.edit_outlined,
                    color: AppColors.accent,
                  ),

                  filled: true,
                  fillColor: AppColors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // outfit preview
              const Text(
                'Outfit Preview',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: AppColors.lightBeige,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [

                    const Icon(
                      Icons.checkroom_outlined,
                      size: 65,
                      color: AppColors.accent,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Your outfit will appear here',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBrown,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Select clothing pieces to build your look.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Select Clothing',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 15),

              ...categories.map((category) {

                final selectedItem = selectedItems[category];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Row(
                    children: [

                      Container(
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: AppColors.lightBeige,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: Icon(
                          _getCategoryIcon(category),
                          color: AppColors.accent,
                          size: 25,
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              category,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkBrown,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              selectedItem ?? 'No item selected',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // button
                      IconButton(
                        onPressed: () {

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Your $category collection will be connected later.',
                              ),
                            ),
                          );

                        },

                        icon: const Icon(
                          Icons.add_circle_outline,
                          color: AppColors.darkBrown,
                        ),
                      ),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 20),

              // save button
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(

                  onPressed: () {

                    if (outfitNameController.text.trim().isEmpty) {

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please enter an outfit name.',
                          ),
                        ),
                      );

                      return;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Outfit details completed! Saving will be implemented later.',
                        ),
                      ),
                    );
                  },

                  icon: const Icon(Icons.save_outlined),

                  label: const Text(
                    'Save Outfit',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkBrown,
                    foregroundColor: AppColors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {

    switch (category) {
      case 'Top':
        return Icons.checkroom;

      case 'Bottom':
        return Icons.accessibility_new;

      case 'Shoes':
        return Icons.shopping_bag_outlined;

      case 'Outerwear':
        return Icons.dry_cleaning_outlined;

      default:
        return Icons.checkroom;
    }
  }
}
