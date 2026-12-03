import 'dart:math';

const _entityIdCharacters =
    'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
final _entityIdRandom = Random.secure();

String generateEntityId() {
  return List.generate(
    20,
    (_) =>
        _entityIdCharacters[_entityIdRandom.nextInt(
          _entityIdCharacters.length,
        )],
  ).join();
}

String resolveEntityId(Object? id) {
  if (id is String && id.trim().isNotEmpty) return id;
  return generateEntityId();
}
