import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/services/storage_service.dart';

void main() {
  group('InMemoryStore', () {
    test('getString returns null for a missing key', () async {
      final store = InMemoryStore();
      expect(await store.getString('missing'), isNull);
    });

    test('setString then getString round-trips the value', () async {
      final store = InMemoryStore();
      await store.setString('k', 'v');
      expect(await store.getString('k'), 'v');
    });

    test('remove deletes a stored key', () async {
      final store = InMemoryStore();
      await store.setString('k', 'v');
      await store.remove('k');
      expect(await store.getString('k'), isNull);
    });
  });

  group('JsonListCodec', () {
    test('read returns an empty list when nothing is stored', () async {
      final store = InMemoryStore();
      final result = await JsonListCodec.read(store, 'key');
      expect(result, isEmpty);
    });

    test('write then read round-trips a list of maps', () async {
      final store = InMemoryStore();
      final data = [
        {'id': '1', 'name': 'Alpha'},
        {'id': '2', 'name': 'Beta'},
      ];
      await JsonListCodec.write(store, 'key', data);
      final result = await JsonListCodec.read(store, 'key');
      expect(result.length, 2);
      expect(result[0]['name'], 'Alpha');
      expect(result[1]['id'], '2');
    });

    test('read fails safe to an empty list on corrupted data', () async {
      final store = InMemoryStore();
      await store.setString('key', 'not valid json {{{');
      final result = await JsonListCodec.read(store, 'key');
      expect(result, isEmpty);
    });
  });
}
