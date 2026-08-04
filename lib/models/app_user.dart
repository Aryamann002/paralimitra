import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String uid;
  final String phone;
  final String? displayName;
  final DateTime createdAt;

  const AppUser({
    required this.uid,
    required this.phone,
    this.displayName,
    required this.createdAt,
  });

  factory AppUser.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return AppUser(
      uid: doc.id,
      phone: d['phone'] as String? ?? '',
      displayName: d['displayName'] as String?,
      createdAt: (d['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'phone': phone,
        'displayName': displayName,
        'createdAt': FieldValue.serverTimestamp(),
      };

  String get shortName =>
      displayName?.isNotEmpty == true ? displayName! : phone;
}
