import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// A JWT that PocketBase's auth store reads as valid until 2100.
final String validToken = [
  base64Url.encode(utf8.encode('{"alg":"HS256","typ":"JWT"}')),
  base64Url.encode(utf8.encode('{"exp":4102444800,"id":"user12345"}')),
  'signature',
].join('.').replaceAll('=', '');

/// The user record a sign-in answers with.
Map<String, dynamic> userRecord({
  String id = 'user12345',
  String email = 'apoorva@example.com',
  bool verified = true,
}) => {
  'id': id,
  'collectionId': '_pb_users_auth_',
  'collectionName': 'users',
  'email': email,
  'verified': verified,
};

/// One request the fake server saw.
typedef SeenRequest = ({
  String method,
  String path,
  Map<String, String> query,
  Object? body,
});

/// A fake PocketBase server: [answer] gets each request and returns the
/// status and JSON body to send back; every request is kept in [seen].
final class FakePocketBase {
  /// Answers with [answer].
  new(this.answer);

  /// The status and JSON for a request.
  (int, Object?) Function(SeenRequest request) answer;

  /// The requests, in order.
  final List<SeenRequest> seen = [];

  /// An HTTP client that talks to this fake.
  http.Client client() => MockClient((request) async {
    final seenRequest = (
      method: request.method,
      path: request.url.path,
      query: request.url.queryParameters,
      body: request.body.isEmpty ? null : jsonDecode(request.body),
    );
    seen.add(seenRequest);
    final (status, body) = answer(seenRequest);
    return http.Response(
      body == null ? '' : jsonEncode(body),
      status,
      headers: {'content-type': 'application/json'},
    );
  });
}

/// A page of [items] as `getFullList` reads it.
Map<String, dynamic> pageOf(List<Map<String, dynamic>> items) => {
  'page': 1,
  'perPage': 500,
  'totalItems': items.length,
  'totalPages': 1,
  'items': items,
};
