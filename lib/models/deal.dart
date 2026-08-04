import 'package:cloud_firestore/cloud_firestore.dart';

class Deal {
  final String id;
  final String listingType; // straw | machine
  final String listingId;
  final String sellerId;
  final String sellerPhone;
  final String buyerId;
  final String buyerPhone;
  final String completedBy;
  final DateTime createdAt;
  final DateTime completedAt;

  const Deal({
    required this.id,
    required this.listingType,
    required this.listingId,
    required this.sellerId,
    required this.sellerPhone,
    required this.buyerId,
    required this.buyerPhone,
    required this.completedBy,
    required this.createdAt,
    required this.completedAt,
  });

  factory Deal.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return Deal(
      id: doc.id,
      listingType: d['listingType'] as String? ?? '',
      listingId: d['listingId'] as String? ?? '',
      sellerId: d['sellerId'] as String? ?? '',
      sellerPhone: d['sellerPhone'] as String? ?? '',
      buyerId: d['buyerId'] as String? ?? '',
      buyerPhone: d['buyerPhone'] as String? ?? '',
      completedBy: d['completedBy'] as String? ?? '',
      createdAt: (d['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      completedAt: (d['completedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'listingType': listingType,
        'listingId': listingId,
        'sellerId': sellerId,
        'sellerPhone': sellerPhone,
        'buyerId': buyerId,
        'buyerPhone': buyerPhone,
        'completedBy': completedBy,
        'createdAt': FieldValue.serverTimestamp(),
        'completedAt': FieldValue.serverTimestamp(),
      };
}

