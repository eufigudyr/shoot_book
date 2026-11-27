import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shoot_book/core/models/location_model.dart';
import 'package:shoot_book/core/models/participant_model.dart';
import 'package:shoot_book/core/models/prop_model.dart';
import 'package:shoot_book/core/models/shoot_model.dart';
import 'package:shoot_book/core/providers/location_provider.dart';
import 'package:shoot_book/core/providers/participant_provider.dart';
import 'package:shoot_book/core/providers/prop_provider.dart';
import 'package:shoot_book/core/providers/shoot_provider.dart';
import 'package:shoot_book/core/services/local_storage_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('stores the same list key separately for each user', () async {
    final firstUserStorage = LocalStorageService(userId: 'user-a');
    final secondUserStorage = LocalStorageService(userId: 'user-b');

    await firstUserStorage.saveList('locations', [
      {'title': 'First user studio'},
    ]);
    await secondUserStorage.saveList('locations', [
      {'title': 'Second user studio'},
    ]);

    expect(await firstUserStorage.loadList('locations'), [
      {'title': 'First user studio'},
    ]);
    expect(await secondUserStorage.loadList('locations'), [
      {'title': 'Second user studio'},
    ]);
  });

  test('keeps anonymous data separate from signed-in user data', () async {
    final anonymousStorage = LocalStorageService(userId: null);
    final signedInStorage = LocalStorageService(userId: 'user-a');

    await anonymousStorage.saveList('shoots', [
      {'title': 'Anonymous shoot'},
    ]);

    expect(await signedInStorage.loadList('shoots'), isEmpty);
    expect(await anonymousStorage.loadList('shoots'), [
      {'title': 'Anonymous shoot'},
    ]);
  });

  test(
    'location provider reloads data when the signed-in user changes',
    () async {
      final provider = LocationProvider();
      await provider.setUserId('user-a');
      await provider.addLocation(
        LocationModel(
          title: 'User A location',
          subtitle: '',
          notes: '',
          imageUrl: '',
        ),
      );

      await provider.setUserId('user-b');
      expect(
        provider.locations.any((location) => location.title == 'Forest Cabin'),
        isTrue,
      );
      expect(
        provider.locations.any(
          (location) => location.title == 'User A location',
        ),
        isFalse,
      );

      await provider.addLocation(
        LocationModel(
          title: 'User B location',
          subtitle: '',
          notes: '',
          imageUrl: '',
        ),
      );
      await provider.setUserId('user-a');

      expect(
        provider.locations.any(
          (location) => location.title == 'User A location',
        ),
        isTrue,
      );
      expect(
        provider.locations.any(
          (location) => location.title == 'User B location',
        ),
        isFalse,
      );
    },
  );

  test('other list providers also isolate records by signed-in user', () async {
    final propProvider = PropProvider();
    await propProvider.setUserId('user-a');
    await propProvider.addProp(
      PropModel(
        title: 'User A prop',
        quantity: 1,
        description: '',
        imageUrl: '',
      ),
    );
    await propProvider.setUserId('user-b');
    expect(
      propProvider.props.any((prop) => prop.title == 'Vintage Leather Chair'),
      isTrue,
    );
    expect(
      propProvider.props.any((prop) => prop.title == 'User A prop'),
      isFalse,
    );
    await propProvider.setUserId('user-a');
    expect(
      propProvider.props.any((prop) => prop.title == 'User A prop'),
      isTrue,
    );

    final participantProvider = ParticipantProvider();
    await participantProvider.setUserId('user-a');
    await participantProvider.addParticipant(
      ParticipantModel(
        name: 'User A participant',
        role: '',
        contactInfo: '',
        notes: '',
        imageUrl: '',
      ),
    );
    await participantProvider.setUserId('user-b');
    expect(
      participantProvider.participants.any(
        (participant) => participant.name == 'Alisha Miller',
      ),
      isTrue,
    );
    expect(
      participantProvider.participants.any(
        (participant) => participant.name == 'User A participant',
      ),
      isFalse,
    );
    await participantProvider.setUserId('user-a');
    expect(
      participantProvider.participants.any(
        (participant) => participant.name == 'User A participant',
      ),
      isTrue,
    );

    final shootProvider = ShootProvider();
    await shootProvider.setUserId('user-a');
    await shootProvider.addShoot(
      ShootModel(
        title: 'User A shoot',
        type: '',
        date: DateTime(2026),
        timeFrame: '',
        notes: '',
      ),
    );
    await shootProvider.setUserId('user-b');
    expect(shootProvider.shoots, hasLength(2));
    expect(
      shootProvider.shoots.any((shoot) => shoot.title == 'User A shoot'),
      isFalse,
    );
    await shootProvider.setUserId('user-a');
    expect(
      shootProvider.shoots.any((shoot) => shoot.title == 'User A shoot'),
      isTrue,
    );
  });

  test('does not reseed demo data after a user deletes all records', () async {
    final provider = LocationProvider();
    await provider.setUserId('user-c');
    expect(provider.locations, isNotEmpty);

    while (provider.locations.isNotEmpty) {
      await provider.deleteLocation(provider.locations.length - 1);
    }

    final reloadedProvider = LocationProvider();
    await reloadedProvider.setUserId('user-c');

    expect(reloadedProvider.locations, isEmpty);
  });
}
