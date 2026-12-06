import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context, String id, String path) {
  return Response(body: 'user $id file $path');
}
