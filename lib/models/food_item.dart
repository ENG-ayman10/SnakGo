class FoodItem {
  final int id;
  final String title;
  final String imageUrl;
  final double price;
  final String description;
  final String category;

  const FoodItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.category,
  });

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: (json['id'] ?? 0) as int,
      title: (json['title'] ?? '').toString(),
      imageUrl: (json['image'] ?? '').toString(),
      price: ((json['price'] ?? 0) as num).toDouble(),
      description: (json['description'] ?? '').toString(),
      category: (json['category'] ?? 'snack').toString(),
    );
  }
}
