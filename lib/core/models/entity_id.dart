int _entityIdSequence = 0;

String generateEntityId() {
  _entityIdSequence++;
  return '${DateTime.now().microsecondsSinceEpoch}-$_entityIdSequence';
}
