class ChatSummary {
  final String chatId;
  final String employerId;
  final String userId;
  final String jobId;
  final String lastMessage;
  final DateTime? lastTimestamp;
  final int unreadForEmployer;
  final int unreadForUser;

  ChatSummary({
    required this.chatId,
    required this.employerId,
    required this.userId,
    required this.jobId,
    required this.lastMessage,
    required this.lastTimestamp,
    required this.unreadForEmployer,
    required this.unreadForUser,
  });

  factory ChatSummary.fromMap(Map<String, dynamic> m) => ChatSummary(
    chatId: m['chatId'] ?? '',
    employerId: m['employerId'] ?? '',
    userId: m['userId'] ?? '',
    jobId: m['jobId'] ?? '',
    lastMessage: m['lastMessage'] ?? '',
    lastTimestamp: m['lastTimestamp'] != null
        ? (m['lastTimestamp'] is DateTime
        ? m['lastTimestamp'] as DateTime
        : (m['lastTimestamp'] is Map || m['lastTimestamp'] is Object
        ? (m['lastTimestamp'] is Map && m['lastTimestamp']['_seconds'] != null)
        ? DateTime.fromMillisecondsSinceEpoch(
        (m['lastTimestamp']['_seconds'] * 1000).toInt())
        : null
        : DateTime.tryParse(m['lastTimestamp'].toString())))
        : null,
    unreadForEmployer: (m['unreadForEmployer'] ?? 0) as int,
    unreadForUser: (m['unreadForUser'] ?? 0) as int,
  );

  Map<String, dynamic> toMap() => {
    'chatId': chatId,
    'employerId': employerId,
    'userId': userId,
    'jobId': jobId,
    'lastMessage': lastMessage,
    'lastTimestamp': lastTimestamp?.toIso8601String(),
    'unreadForEmployer': unreadForEmployer,
    'unreadForUser': unreadForUser,
  };
}
