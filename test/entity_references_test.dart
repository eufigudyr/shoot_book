import 'package:flutter_test/flutter_test.dart';
import 'package:shoot_book/core/helpers/entity_reference_helper.dart';
import 'package:shoot_book/core/models/location_model.dart';
import 'package:shoot_book/core/models/prop_model.dart';
import 'package:shoot_book/core/models/shoot_model.dart';

void main() {
  test('entity IDs survive serialization and are unique when generated', () {
    LocationModel createLocation() =>
        LocationModel(title: 'Studio', subtitle: '', notes: '', imageUrl: '');

    final first = createLocation();
    final second = createLocation();
    final restored = LocationModel.fromJson(first.toJson());

    expect(first.id, isNotEmpty);
    expect(second.id, isNot(first.id));
    expect(restored.id, first.id);
  });

  test('shoot entity IDs round-trip while legacy names remain supported', () {
    final shoot = ShootModel(
      title: 'Session',
      type: 'Portrait',
      date: DateTime(2026),
      timeFrame: '10:00 AM - 12:00 PM',
      locations: ['Studio'],
      locationIds: ['location-1'],
      participants: ['Alex'],
      participantIds: ['participant-1'],
      props: ['Light'],
      propIds: ['prop-1'],
      notes: '',
    );
    final restored = ShootModel.fromJson(shoot.toJson());
    final legacyShoot = ShootModel.fromJson({
      'title': 'Legacy session',
      'type': 'Portrait',
      'date': '2026-01-01T00:00:00.000',
      'timeFrame': '',
      'locations': ['Old studio'],
      'participants': [],
      'props': [],
      'notes': '',
    });

    expect(restored.locationIds, ['location-1']);
    expect(restored.participantIds, ['participant-1']);
    expect(restored.propIds, ['prop-1']);
    expect(legacyShoot.locations, ['Old studio']);
    expect(legacyShoot.locationIds, isEmpty);
  });

  test('labels use current entity names for selected IDs', () {
    final updatedProp = PropModel(
      id: 'prop-1',
      title: 'Updated light',
      quantity: 1,
      description: '',
      imageUrl: '',
    );

    final labels = resolveEntityLabels(
      entities: [updatedProp],
      selectedIds: ['prop-1'],
      legacyNames: ['Old light'],
      idOf: (prop) => prop.id,
      labelOf: (prop) => prop.title,
    );

    expect(labels, ['Updated light']);
  });

  test('legacy shoot labels are retained until IDs can be resolved', () {
    final labels = resolveEntityLabels<LocationModel>(
      entities: const [],
      selectedIds: const [],
      legacyNames: const ['Old studio'],
      idOf: (location) => location.id,
      labelOf: (location) => location.title,
    );

    expect(labels, ['Old studio']);
  });
}
