
class ClothingModel {

  final String id;
  final String name;
  final String category;
  final String colour;
  final String style;

  final String? imagePath;

  final bool isFavourite;

  ClothingModel({
    required this.id,
    required this.name,
    required this.category,
    required this.colour,
    required this.style,
    this.imagePath,
    this.isFavourite = false,
  });

  ClothingModel copyWith({
    String? id,
    String? name,
    String? category,
    String? colour,
    String? style,
    String? imagePath,
    bool? isFavourite,
  }) {
    return ClothingModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      colour: colour ?? this.colour,
      style: style ?? this.style,
      imagePath: imagePath ?? this.imagePath,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }
}
