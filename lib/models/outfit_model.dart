
class OutfitModel {

  final String id;
  final String name;
  final Map<String, String> clothingIds;

  final DateTime createdAt;
  final bool isFavourite;

  OutfitModel({
    required this.id,
    required this.name,
    required this.clothingIds,
    required this.createdAt,
    this.isFavourite = false,
  });

  OutfitModel copyWith({
    String? id,
    String? name,
    Map<String, String>? clothingIds,
    DateTime? createdAt,
    bool? isFavourite,
  }) {
    return OutfitModel(
      id: id ?? this.id,
      name: name ?? this.name,
      clothingIds: clothingIds ?? this.clothingIds,
      createdAt: createdAt ?? this.createdAt,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }

}
