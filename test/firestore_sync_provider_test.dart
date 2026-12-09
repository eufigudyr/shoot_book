import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:shoot_book/core/providers/firestore_sync_provider.dart';

void main() {
  test('tracks queued writes until Firestore acknowledges them', () async {
    final sync = FirestoreSyncProvider.instance;
    final write = Completer<void>();

    sync.trackWrite(write.future);

    expect(sync.pendingWrites, 1);
    expect(sync.lastError, isNull);

    write.complete();
    await Future<void>.delayed(Duration.zero);

    expect(sync.pendingWrites, 0);
  });

  test('exposes write failures to the app', () async {
    final sync = FirestoreSyncProvider.instance;
    final write = Completer<void>();

    sync.trackWrite(write.future);
    write.completeError(StateError('permission denied'));
    await Future<void>.delayed(Duration.zero);

    expect(sync.pendingWrites, 0);
    expect(sync.lastError, contains('permission denied'));
    sync.dismissError();
  });
}
