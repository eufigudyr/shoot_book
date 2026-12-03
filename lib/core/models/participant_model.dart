import 'entity_id.dart';

class ParticipantModel {
  final String id;
  final String name;
  final String role;
  final String contactInfo;
  final String notes;
  final String imageUrl;

  ParticipantModel({
    String? id,
    required this.name,
    required this.role,
    required this.contactInfo,
    required this.notes,
    required this.imageUrl,
  }) : id = resolveEntityId(id);

  // Перетворення в Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'contactInfo': contactInfo,
      'notes': notes,
      'imageUrl': imageUrl,
    };
  }

  // Створення моделі з Map
  factory ParticipantModel.fromJson(
    Map<String, dynamic> json, [
    String? docId,
  ]) {
    return ParticipantModel(
      id: resolveEntityId(docId ?? json['id']),
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      contactInfo: json['contactInfo'] ?? '',
      notes: json['notes'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}
