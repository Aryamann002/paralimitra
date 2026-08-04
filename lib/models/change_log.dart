import 'package:cloud_firestore/cloud_firestore.dart';

enum LogAction { created, edited, deleted }

class ChangeLog {
  final String id;
  final String userId;
  final String userPhone;
  final LogAction action;
  final Map<String, dynamic> changes; // {'fieldName': {'from': x, 'to': y}}
  final DateTime timestamp;

  const ChangeLog({
    required this.id,
    required this.userId,
    this.userPhone = '',
    required this.action,
    required this.changes,
    required this.timestamp,
  });

  factory ChangeLog.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return ChangeLog(
      id: doc.id,
      userId: d['userId'] as String? ?? '',
      userPhone: d['userPhone'] as String? ?? '',
      action: LogAction.values.firstWhere(
        (e) => e.name == (d['action'] as String? ?? 'edited'),
        orElse: () => LogAction.edited,
      ),
      changes: Map<String, dynamic>.from(d['changes'] as Map? ?? {}),
      timestamp: (d['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'userId': userId,
        'action': action.name,
        'changes': changes,
        'timestamp': FieldValue.serverTimestamp(),
      };

  String get actionLabel {
    switch (action) {
      case LogAction.created:
        return 'Created listing';
      case LogAction.edited:
        return 'Edited listing';
      case LogAction.deleted:
        return 'Deleted listing';
    }
  }
}
