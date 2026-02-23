class FoodItem {
  final String name;
  final String category;
  final String emoji;
  final List<String> compatibleMoods;
  final String description;

  FoodItem({
    required this.name,
    required this.category,
    required this.emoji,
    required this.compatibleMoods,
    required this.description,
  });
}