import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

import '../../../../../routes/users/[id]/files/[...path].dart' as route;

class _MockRequestContext extends Mock implements RequestContext {}

void main() {
  group('GET /', () {
    test('responds with a 200 and the user id + file path', () {
      const id = 'id';
      const path = 'docs/readme.txt';
      final context = _MockRequestContext();
      final response = route.onRequest(context, id, path);
      expect(response.statusCode, equals(HttpStatus.ok));
      expect(response.body(), completion(equals('user $id file $path')));
    });
  });
}
