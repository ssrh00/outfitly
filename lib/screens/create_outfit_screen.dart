
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/clothing_model.dart';
import '../models/outfit_model.dart';
import '../providers/clothing_provider.dart';
import '../providers/outfit_provider.dart';
import '../utils/app_colors.dart';

class CreateOutfitScreen extends StatefulWidget {
  const CreateOutfitScreen({super.key});

  @override
  State<CreateOutfitScreen> createState() =>
      _CreateOutfitScreenState();
}

class _CreateOutfitScreenState extends State<CreateOutfitScreen> {

  final TextEditingController outfitNameController =
      TextEditingController();

  final Map<String, String> categories = {
    'Top': 'Tops',
    'Bottom': 'Bottoms',
    'Shoes': 'Shoes',
    'Outerwear': 'Outerwear',
  };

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

  void _selectClothing(String category) {

    // get available clothing from ClothingProvider
    final clothingProvider = context.read<ClothingProvider>();

    final wardrobeCategory = categories[category]!;

    final availableItems =
        clothingProvider.getByCategory(wardrobeCategory);

    if (availableItems.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'No $wardrobeCategory available. Add clothing to your wardrobe first.',
          ),
        ),
      );

      return;
    }

    showModalBottomSheet<ClothingModel>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),

      builder: (sheetContext) {

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  'Select Clothing',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Choose your $category.',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                  ),
                ),

                const SizedBox(height: 15),

                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: availableItems.length,

                    separatorBuilder: (context, index) {
                      return const Divider();
                    },

                    itemBuilder: (context, index) {

                      final item = availableItems[index];

                      return ListTile(

                        leading: CircleAvatar(
                          backgroundColor: AppColors.lightBeige,
                          child: const Icon(
                            Icons.checkroom,
                            color: AppColors.darkBrown,
                          ),
                        ),

                        title: Text(
                          item.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(
                          '${item.colour} • ${item.style}',
                        ),

                        trailing: const Icon(
                          Icons.add_circle_outline,
                          color: AppColors.darkBrown,
                        ),

                        onTap: () {
                          Navigator.pop(sheetContext, item);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).then((selectedClothing) {

      if (selectedClothing != null && mounted) {

        setState(() {
          selectedItems[category] = selectedClothing.id;
        });
      }
    });
  }

  ClothingModel? _getSelectedClothing(
    String category,
    List<ClothingModel> clothingItems,
  ) {

    final selectedId = selectedItems[category];

    if (selectedId == null) {
      return null;
    }

    try {
      return clothingItems.firstWhere(
        (item) => item.id == selectedId,
      );
    } catch (e) {
      return null;
    }
  }

  void _saveOutfit() {

    final outfitName = outfitNameController.text.trim();

    if (outfitName.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter an outfit name.'),
        ),
      );

      return;
    }

    final hasSelectedClothing = selectedItems.values.any(
      (item) => item != null,
    );

    if (!hasSelectedClothing) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one clothing item.'),
        ),
      );

      return;
    }

    final selectedClothingIds = <String, String>{};

    selectedItems.forEach((category, id) {

      if (id != null) {
        selectedClothingIds[category] = id;
      }
    });

    final newOutfit = OutfitModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: outfitName,
      clothingIds: selectedClothingIds,
      createdAt: DateTime.now(),
    );

    // save outfit through OutfitProvider
    context.read<OutfitProvider>().addOutfit(newOutfit);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Outfit saved successfully!'),
        backgroundColor: Colors.green,
      ),
    );

    setState(() {

      outfitNameController.clear();

      selectedItems.updateAll(
        (category, id) => null,
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    final clothingItems =
        context.watch<ClothingProvider>().clothingItems;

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

                    if (selectedItems.values.every(
                      (item) => item == null,
                    )) ...[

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

                    ] else ...[

                      Text(
                        outfitNameController.text.isEmpty
                            ? 'Your Selected Outfit'
                            : outfitNameController.text,

                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.darkBrown,
                        ),
                      ),

                      const SizedBox(height: 12),

                      ...categories.keys.map((category) {

                        final selectedItem =
                            _getSelectedClothing(
                          category,
                          clothingItems,
                        );

                        if (selectedItem == null) {
                          return const SizedBox.shrink();
                        }

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 5,
                          ),

                          child: Row(
                            children: [

                              Icon(
                                _getCategoryIcon(category),
                                color: AppColors.accent,
                              ),

                              const SizedBox(width: 10),

                              Expanded(
                                child: Text(
                                  selectedItem.name,
                                  style: const TextStyle(
                                    color: AppColors.darkBrown,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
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

              ...categories.keys.map((category) {

                final selectedItem =
                    _getSelectedClothing(
                  category,
                  clothingItems,
                );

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
                              selectedItem?.name ??
                                  'No item selected',

                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                     IconButton(
                        onPressed: () {
                          _selectClothing(category);
                        },

                        icon: Icon(
                          selectedItem == null
                              ? Icons.add_circle_outline
                              : Icons.edit_outlined,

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

                  onPressed: _saveOutfit,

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
