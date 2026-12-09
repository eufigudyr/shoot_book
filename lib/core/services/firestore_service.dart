import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/shoot_model.dart';
import '../models/location_model.dart';
import '../models/participant_model.dart';
import '../models/prop_model.dart';
import '../providers/firestore_sync_provider.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // зйомки
  void addShoot(String userId, ShootModel shoot) {
    final document = _db
        .collection('users')
        .doc(userId)
        .collection('shoots')
        .doc(shoot.id);
    FirestoreSyncProvider.instance.trackWrite(
      document.set(_withoutId(shoot.toJson())),
    );
  }

  void updateShoot(String userId, String shootId, ShootModel shoot) {
    FirestoreSyncProvider.instance.trackWrite(
      _db
          .collection('users')
          .doc(userId)
          .collection('shoots')
          .doc(shootId)
          .update(_withoutId(shoot.toJson())),
    );
  }

  void deleteShoot(String userId, String shootId) {
    FirestoreSyncProvider.instance.trackWrite(
      _db
          .collection('users')
          .doc(userId)
          .collection('shoots')
          .doc(shootId)
          .delete(),
    );
  }

  Stream<List<ShootModel>> getShootsStream(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('shoots')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => ShootModel.fromJson(doc.data(), doc.id))
              .toList();
        });
  }

  // локації
  void addLocation(String userId, LocationModel location) {
    final document = _db
        .collection('users')
        .doc(userId)
        .collection('locations')
        .doc(location.id);
    FirestoreSyncProvider.instance.trackWrite(
      document.set(_withoutId(location.toJson())),
    );
  }

  void updateLocation(
    String userId,
    String locationId,
    LocationModel location,
  ) {
    FirestoreSyncProvider.instance.trackWrite(
      _db
          .collection('users')
          .doc(userId)
          .collection('locations')
          .doc(locationId)
          .update(_withoutId(location.toJson())),
    );
  }

  void deleteLocation(String userId, String locationId) {
    FirestoreSyncProvider.instance.trackWrite(
      _db
          .collection('users')
          .doc(userId)
          .collection('locations')
          .doc(locationId)
          .delete(),
    );
  }

  Stream<List<LocationModel>> getLocationsStream(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('locations')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => LocationModel.fromJson(doc.data(), doc.id))
              .toList();
        });
  }

  // учасники
  void addParticipant(String userId, ParticipantModel participant) {
    final document = _db
        .collection('users')
        .doc(userId)
        .collection('participants')
        .doc(participant.id);
    FirestoreSyncProvider.instance.trackWrite(
      document.set(_withoutId(participant.toJson())),
    );
  }

  void updateParticipant(
    String userId,
    String participantId,
    ParticipantModel participant,
  ) {
    FirestoreSyncProvider.instance.trackWrite(
      _db
          .collection('users')
          .doc(userId)
          .collection('participants')
          .doc(participantId)
          .update(_withoutId(participant.toJson())),
    );
  }

  void deleteParticipant(String userId, String participantId) {
    FirestoreSyncProvider.instance.trackWrite(
      _db
          .collection('users')
          .doc(userId)
          .collection('participants')
          .doc(participantId)
          .delete(),
    );
  }

  Stream<List<ParticipantModel>> getParticipantsStream(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('participants')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => ParticipantModel.fromJson(doc.data(), doc.id))
              .toList();
        });
  }

  // реквізит
  void addProp(String userId, PropModel prop) {
    final document = _db
        .collection('users')
        .doc(userId)
        .collection('props')
        .doc(prop.id);
    FirestoreSyncProvider.instance.trackWrite(
      document.set(_withoutId(prop.toJson())),
    );
  }

  void updateProp(String userId, String propId, PropModel prop) {
    FirestoreSyncProvider.instance.trackWrite(
      _db
          .collection('users')
          .doc(userId)
          .collection('props')
          .doc(propId)
          .update(_withoutId(prop.toJson())),
    );
  }

  void deleteProp(String userId, String propId) {
    FirestoreSyncProvider.instance.trackWrite(
      _db
          .collection('users')
          .doc(userId)
          .collection('props')
          .doc(propId)
          .delete(),
    );
  }

  Stream<List<PropModel>> getPropsStream(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('props')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => PropModel.fromJson(doc.data(), doc.id))
              .toList();
        });
  }

  Map<String, dynamic> _withoutId(Map<String, dynamic> data) {
    return Map<String, dynamic>.from(data)..remove('id');
  }
}
