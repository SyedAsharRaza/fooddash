
class MenuItem {
  String id;
  String name;
  String description;
  double price;
  String categoryId;
  bool isAvailable;
  int preparationTime;
  List<String> ingredients;
  double rating;
  int reviewCount;
  DateTime createdAt;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.categoryId,
    this.isAvailable = true,
    this.preparationTime = 30,
    this.ingredients = const [],
    this.rating = 0.0,
    this.reviewCount = 0,
    DateTime? createdAt,
  }) : this.createdAt = createdAt ?? DateTime.now();
}
