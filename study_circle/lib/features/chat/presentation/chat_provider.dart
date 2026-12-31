import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/chat_message.dart';

class ChatNotifier extends Notifier<Map<String, List<ChatMessage>>> {
  @override
  Map<String, List<ChatMessage>> build() {
    final now = DateTime.now();
    return {
      '1': [
        ChatMessage(
          id: 'c1',
          circleId: '1',
          senderName: 'Priya Nair',
          text: 'Hey everyone! Are we covering Riverpod AsyncNotifier today?',
          timestamp: now.subtract(const Duration(minutes: 18)),
          isMe: false,
        ),
        ChatMessage(
          id: 'c2',
          circleId: '1',
          senderName: 'Marcus Chen',
          text: 'Yes! I prepared a quick example with GoRouter.',
          timestamp: now.subtract(const Duration(minutes: 12)),
          isMe: false,
        ),
      ],
    };
  }

  void sendMessage({
    required String circleId,
    required String text,
    required String senderName,
  }) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final existing = state[circleId] ?? const [];
    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      circleId: circleId,
      senderName: senderName,
      text: trimmed,
      timestamp: DateTime.now(),
      isMe: true,
    );

    state = {
      ...state,
      circleId: [...existing, message],
    };
  }
}

final chatProvider =
    NotifierProvider<ChatNotifier, Map<String, List<ChatMessage>>>(
  ChatNotifier.new,
);
