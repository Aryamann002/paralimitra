import 'package:cloud_firestore/cloud_firestore.dart';

class DealRequest {
  final String id;
  final String listingType;
  final String listingId;
  final String sellerId;
  final String sellerPhone;
  final String buyerId;
  final String buyerPhone;
  final String status; // pending | accepted | rejected
  final double? requestedTonnes;
  final double? pricePerTonne;
  final String? machineType;
  final double? pricePerAcre;
  final DateTime createdAt;
  final DateTime updatedAt;

  const DealRequest({
    required this.id,
    required this.listingType,
    required this.listingId,
    required this.sellerId,
    required this.sellerPhone,
    required this.buyerId,
    required this.buyerPhone,
    required this.status,
    this.requestedTonnes,
    this.pricePerTonne,
    this.machineType,
    this.pricePerAcre,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DealRequest.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? const {};
    return DealRequest(
      id: doc.id,
      listingType: d['listingType'] as String? ?? '',
      listingId: d['listingId'] as String? ?? '',
      sellerId: d['sellerId'] as String? ?? '',
      sellerPhone: d['sellerPhone'] as String? ?? '',
      buyerId: d['buyerId'] as String? ?? '',
      buyerPhone: d['buyerPhone'] as String? ?? '',
      status: d['status'] as String? ?? 'pending',
      requestedTonnes: (d['requestedTonnes'] as num?)?.toDouble(),
      pricePerTonne: (d['pricePerTonne'] as num?)?.toDouble(),
      machineType: d['machineType'] as String?,
      pricePerAcre: (d['pricePerAcre'] as num?)?.toDouble(),
      createdAt: (d['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (d['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

