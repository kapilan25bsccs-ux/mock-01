class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.circleId,
    required this.senderName,
    required this.text,
    required this.timestamp,
    required this.isMe,
  });

  final String id;
  final String circleId;
  final String senderName;
  final String text;
  final DateTime timestamp;
  final bool isMe;
}
