import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/message.dart';

/// Service for saving and retrieving chat messages.
///
/// Saves chat history to Firestore with a local fallback on failure.
class FirebaseService {
  static final List<Map<String, dynamic>> _localMessages = [];
  static const bool isFirebaseConfigured = true;

  /// Save a conversation exchange (user message + bot reply) to storage.
  static Future<void> saveConversation({
    required ChatMessage userMessage,
    required ChatMessage botMessage,
  }) async {
    final data = {
      'userMessage': userMessage.text,
      'botResponse': botMessage.text,
      'timestamp': DateTime.now().toIso8601String(),
      'userMessageId': userMessage.id,
      'botMessageId': botMessage.id,
    };

    try {
      await FirebaseFirestore.instance.collection('conversations').add(data);
    } catch (_) {
      _localMessages.add(data);
    }
  }

  static List<Map<String, dynamic>> getLocalMessages() {
    return List.unmodifiable(_localMessages);
  }

  static void clearLocalMessages() {
    _localMessages.clear();
  }
}
