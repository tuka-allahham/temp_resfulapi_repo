import 'dart:convert';

class JwtService {
  Map<String, dynamic> decodePayload(String token) {
    final parts = token.split('.');

    if (parts.length != 3) {
      throw Exception('Invalid JWT token');
    }

    String payload = parts[1];

    payload = base64Url.normalize(payload);

    final decoded = utf8.decode(base64Url.decode(payload));

    return jsonDecode(decoded);
  }
}