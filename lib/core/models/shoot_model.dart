import 'entity_id.dart';

class ShootModel {
  final String id;

  final String title;
  final String type;

  final DateTime date;
  final String timeFrame;

  final List<String> locations;
  final List<String> participants;
  final List<String> props;
  final List<String> locationIds;
  final List<String> participantIds;
  final List<String> propIds;

  final String notes;
  final List<String> moodboardImages;

  ShootModel({
    String? id,
    required this.title,
    required this.type,
    required this.date,
    required this.timeFrame,
    this.locations = const [],
    this.participants = const [],
    this.props = const [],
    this.locationIds = const [],
    this.participantIds = const [],
    this.propIds = const [],
    required this.notes,
    this.moodboardImages = const [],
  }) : id = resolveEntityId(id);

  // Перетворення моделі в Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'date': date.toIso8601String(),
      'timeFrame': timeFrame,
      'locations': locations,
      'participants': participants,
      'props': props,
      'locationIds': locationIds,
      'participantIds': participantIds,
      'propIds': propIds,
      'notes': notes,
      'moodboardImages': moodboardImages,
    };
  }

  // Створення моделі з Map
  factory ShootModel.fromJson(Map<String, dynamic> json, [String? docId]) {
    return ShootModel(
      id: resolveEntityId(docId ?? json['id']),
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
      timeFrame: json['timeFrame'] ?? '',
      locations: List<String>.from(json['locations'] ?? []),
      participants: List<String>.from(json['participants'] ?? []),
      props: List<String>.from(json['props'] ?? []),
      locationIds: List<String>.from(json['locationIds'] ?? []),
      participantIds: List<String>.from(json['participantIds'] ?? []),
      propIds: List<String>.from(json['propIds'] ?? []),
      notes: json['notes'] ?? '',
      moodboardImages: List<String>.from(json['moodboardImages'] ?? []),
    );
  }
}
