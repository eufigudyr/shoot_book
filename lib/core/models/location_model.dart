class LocationModel {
  final String title;
  final String subtitle;
  final String notes;
  final String imageUrl;

  LocationModel({
    required this.title,
    required this.subtitle,
    required this.notes,
    required this.imageUrl,
  });

  // Перетворення в Map
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'subtitle': subtitle,
      'extraInfo': notes,
      'imageUrl': imageUrl,
    };
  }

  // Створення моделі з Map
  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      notes: json['extraInfo'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}