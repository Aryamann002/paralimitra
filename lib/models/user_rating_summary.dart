import 'package:cloud_firestore/cloud_firestore.dart';

class UserRatingSummary {
  final String userId;
  final String userPhone;
  final double average;
  final int count;

  const UserRatingSummary({
    required this.userId,
    required this.userPhone,
    required this.average,
    required this.count,
  });

  factory UserRatingSummary.empty(String userId) {
    return UserRatingSummary(
      userId: userId,
      userPhone: '',
      average: 0,
      count: 0,
    );
  }

  factory UserRatingSummary.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? const {};
    return UserRatingSummary(
      userId: doc.id,
      userPhone: d['userPhone'] as String? ?? '',
      average: (d['average'] as num?)?.toDouble() ?? 0,
      count: (d['count'] as num?)?.toInt() ?? 0,
    );
  }
}

