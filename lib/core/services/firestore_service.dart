import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/shoot_model.dart';
import '../models/location_model.dart';
import '../models/participant_model.dart';
import '../models/prop_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- ЗЙОМКИ ---
  Future<void> addShoot(String userId, ShootModel shoot) async {
    final document = _db
        .collection('users')
        .doc(userId)
        .collection('shoots')
        .doc(shoot.id);
    await document.set(_withoutId(shoot.toJson()));
  }

  Future<void> updateShoot(
    String userId,
    String shootId,
    ShootModel shoot,
  ) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('shoots')
        .doc(shootId)
        .update(_withoutId(shoot.toJson()));
  }

  Future<void> deleteShoot(String userId, String shootId) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('shoots')
        .doc(shootId)
        .delete();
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

  // --- ЛОКАЦІЇ ---
  Future<void> addLocation(String userId, LocationModel location) async {
    final document = _db
        .collection('users')
        .doc(userId)
        .collection('locations')
        .doc(location.id);
    await document.set(_withoutId(location.toJson()));
  }

  Future<void> updateLocation(
    String userId,
    String locationId,
    LocationModel location,
  ) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('locations')
        .doc(locationId)
        .update(_withoutId(location.toJson()));
  }

  Future<void> deleteLocation(String userId, String locationId) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('locations')
        .doc(locationId)
        .delete();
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

  // --- УЧАСНИКИ ---
  Future<void> addParticipant(
    String userId,
    ParticipantModel participant,
  ) async {
    final document = _db
        .collection('users')
        .doc(userId)
        .collection('participants')
        .doc(participant.id);
    await document.set(_withoutId(participant.toJson()));
  }

  Future<void> updateParticipant(
    String userId,
    String participantId,
    ParticipantModel participant,
  ) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('participants')
        .doc(participantId)
        .update(_withoutId(participant.toJson()));
  }

  Future<void> deleteParticipant(String userId, String participantId) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('participants')
        .doc(participantId)
        .delete();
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

  // --- РЕКВІЗИТ ---
  Future<void> addProp(String userId, PropModel prop) async {
    final document = _db
        .collection('users')
        .doc(userId)
        .collection('props')
        .doc(prop.id);
    await document.set(_withoutId(prop.toJson()));
  }

  Future<void> updateProp(String userId, String propId, PropModel prop) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('props')
        .doc(propId)
        .update(_withoutId(prop.toJson()));
  }

  Future<void> deleteProp(String userId, String propId) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('props')
        .doc(propId)
        .delete();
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
