class ParticipantModel {
  final String name;
  final String role;
  final String contactInfo;
  final String notes;
  final String imageUrl;

  ParticipantModel({
    required this.name,
    required this.role,
    required this.contactInfo,
    required this.notes,
    required this.imageUrl,
  });

  // Перетворення в Map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'role': role,
      'contactInfo': contactInfo,
      'notes': notes,
      'imageUrl': imageUrl,
    };
  }

  // Створення моделі з Map
  factory ParticipantModel.fromJson(Map<String, dynamic> json) {
    return ParticipantModel(
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      contactInfo: json['contactInfo'] ?? '',
      notes: json['notes'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}