class PropModel {
  final String title;
  final int quantity;
  final String description;
  final String imageUrl;

  PropModel({
    required this.title,
    required this.quantity,
    required this.description,
    required this.imageUrl,
  });

  // Перетворення в Map
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'quantity': quantity,
      'description': description,
      'imageUrl': imageUrl,
    };
  }

  // Створення моделі з Map
  factory PropModel.fromJson(Map<String, dynamic> json) {
    return PropModel(
      title: json['title'] ?? '',
      quantity: json['quantity'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}