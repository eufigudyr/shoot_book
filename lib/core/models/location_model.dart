import 'entity_id.dart';

class LocationModel {
  final String id;
  final String title;
  final String subtitle;
  final String notes;
  final String imageUrl;

  LocationModel({
    String? id,
    required this.title,
    required this.subtitle,
    required this.notes,
    required this.imageUrl,
  }) : id = id == null || id.isEmpty
           ? generateEntityId()
           : id;

  // Перетворення в Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'extraInfo': notes,
      'imageUrl': imageUrl,
    };
  }

  // Створення моделі з Map
  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id']?.toString(),
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      notes: json['extraInfo'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}
