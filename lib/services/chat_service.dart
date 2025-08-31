// lib/services/chat_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

/// Base URL configurable :
/// - Web  : 127.0.0.1
/// - Android émulateur : 10.0.2.2 (passe via --dart-define)
const String kApiBase = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://127.0.0.1:8000',
);

class ChatService {
  Future<String> send(String text) async {
    final uri = Uri.parse('$kApiBase/chat/');
    final res = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'text': text}),
    );
    if (res.statusCode >= 200 && res.statusCode < 300) {
      final map = jsonDecode(res.body) as Map<String, dynamic>;
      return (map['reply'] as String?) ?? 'Réponse vide';
    }
    throw Exception('Backend ${res.statusCode}: ${res.body}');
  }
}
