List<String> resolveEntityLabels<T>({
  required List<T> entities,
  required List<String> selectedIds,
  required List<String> legacyNames,
  required String Function(T) idOf,
  required String Function(T) labelOf,
}) {
  if (selectedIds.isEmpty) return legacyNames;

  return entities
      .where((entity) => selectedIds.contains(idOf(entity)))
      .map(labelOf)
      .toList();
}
