
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/clothing_model.dart';
import '../providers/clothing_provider.dart';
import '../utils/app_colors.dart';

class AddClothingScreen extends StatefulWidget {
  const AddClothingScreen({super.key});

  @override
  State<AddClothingScreen> createState() =>
      _AddClothingScreenState();
}

class _AddClothingScreenState extends State<AddClothingScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController =
      TextEditingController();

  final List<String> categories = [
    'Tops',
    'Bottoms',
    'Shoes',
    'Outerwear',
    'Accessories',
  ];

  final List<String> colours = [
    'Black',
    'White',
    'Brown',
    'Beige',
    'Blue',
    'Grey',
    'Pink',
    'Red',
    'Green',
    'Other',
  ];

  final List<String> styles = [
    'Casual',
    'Formal',
    'Sporty',
    'Streetwear',
    'Smart Casual',
  ];

  String? selectedCategory;
  String? selectedColour;
  String? selectedStyle;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  // save clothing information (provider)
  void _saveClothing() {

    // Check whether all required fields are completed.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // create new clothing
    final newClothing = ClothingModel(

      id: DateTime.now().microsecondsSinceEpoch.toString(),

      name: nameController.text.trim(),

      category: selectedCategory!,

      colour: selectedColour!,

      style: selectedStyle!,

      imagePath: null,
    );

    context.read<ClothingProvider>().addClothing(newClothing);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Clothing added successfully!'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Add Clothing',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  'Add a New Item',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Add your clothing details to your wardrobe.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                  ),
                ),

                const SizedBox(height: 25),

                // clothing picture section
                _buildLabel('Clothing Picture'),

                const SizedBox(height: 12),

                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Image Picker will be integrated later.',
                        ),
                      ),
                    );
                  },

                  child: Container(
                    width: double.infinity,
                    height: 190,

                    decoration: BoxDecoration(
                      color: AppColors.lightBeige,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: AppColors.border,
                      ),
                    ),

                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Icon(
                          Icons.add_a_photo_outlined,
                          size: 45,
                          color: AppColors.accent,
                        ),

                        SizedBox(height: 12),

                        Text(
                          'Upload Clothing Picture',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBrown,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          'Tap to select from gallery or camera',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // clothing name
                _buildLabel('Clothing Name'),

                const SizedBox(height: 10),

                TextFormField(
                  controller: nameController,

                  decoration: _inputDecoration(
                    'e.g. Black Oversized T-shirt',
                    Icons.checkroom_outlined,
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter clothing name';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // category
                _buildLabel('Category'),

                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,

                  decoration: _inputDecoration(
                    'Select clothing category',
                    Icons.category_outlined,
                  ),

                  items: categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value;
                    });
                  },

                  validator: (value) {
                    if (value == null) {
                      return 'Please select a category';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // color
                _buildLabel('Colour'),

                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  initialValue: selectedColour,

                  decoration: _inputDecoration(
                    'Select clothing colour',
                    Icons.palette_outlined,
                  ),

                  items: colours.map((colour) {
                    return DropdownMenuItem(
                      value: colour,
                      child: Text(colour),
                    );
                  }).toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedColour = value;
                    });
                  },

                  validator: (value) {
                    if (value == null) {
                      return 'Please select a colour';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // style
                _buildLabel('Style'),

                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  initialValue: selectedStyle,

                  decoration: _inputDecoration(
                    'Select clothing style',
                    Icons.style_outlined,
                  ),

                  items: styles.map((style) {
                    return DropdownMenuItem(
                      value: style,
                      child: Text(style),
                    );
                  }).toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedStyle = value;
                    });
                  },

                  validator: (value) {
                    if (value == null) {
                      return 'Please select a style';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 30),

                // save button
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(

                    onPressed: _saveClothing,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkBrown,
                      foregroundColor: AppColors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    child: const Text(
                      'Save Clothing',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: AppColors.darkBrown,
      ),
    );
  }

  InputDecoration _inputDecoration(
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      hintText: hint,

      hintStyle: const TextStyle(
        fontSize: 13,
        color: AppColors.secondaryText,
      ),

      prefixIcon: Icon(
        icon,
        color: AppColors.accent,
      ),

      filled: true,
      fillColor: AppColors.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}
