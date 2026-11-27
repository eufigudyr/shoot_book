import 'entity_id.dart';

class PropModel {
  final String id;
  final String title;
  final int quantity;
  final String description;
  final String imageUrl;

  PropModel({
    String? id,
    required this.title,
    required this.quantity,
    required this.description,
    required this.imageUrl,
  }) : id = id == null || id.isEmpty
           ? generateEntityId()
           : id;

  // Перетворення в Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'quantity': quantity,
      'description': description,
      'imageUrl': imageUrl,
    };
  }

  // Створення моделі з Map
  factory PropModel.fromJson(Map<String, dynamic> json) {
    return PropModel(
      id: json['id']?.toString(),
      title: json['title'] ?? '',
      quantity: json['quantity'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}
