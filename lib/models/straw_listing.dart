import 'package:cloud_firestore/cloud_firestore.dart';

class StrawListing {
  final String id;
  final String userId;        // Firebase Auth UID — owner
  final String userPhone;     // Display reference
  final String farmerName;
  final String district;
  final double quantityTonnes;
  final double pricePerTonne;
  final String phone;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime expiresAt;

  const StrawListing({
    required this.id,
    required this.userId,
    required this.userPhone,
    required this.farmerName,
    required this.district,
    required this.quantityTonnes,
    required this.pricePerTonne,
    required this.phone,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.expiresAt,
  });

  factory StrawListing.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return StrawListing(
      id: doc.id,
      userId: d['userId'] as String? ?? '',
      userPhone: d['userPhone'] as String? ?? '',
      farmerName: d['farmerName'] as String? ?? '',
      district: d['district'] as String? ?? '',
      quantityTonnes: (d['quantityTonnes'] as num?)?.toDouble() ?? 0,
      pricePerTonne: (d['pricePerTonne'] as num?)?.toDouble() ?? 0,
      phone: d['phone'] as String? ?? '',
      notes: d['notes'] as String?,
      createdAt: (d['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (d['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      expiresAt: (d['expiresAt'] as Timestamp?)?.toDate() ??
          DateTime.now().add(const Duration(days: 60)),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'userId': userId,
        'userPhone': userPhone,
        'farmerName': farmerName,
        'district': district,
        'quantityTonnes': quantityTonnes,
        'pricePerTonne': pricePerTonne,
        'phone': phone,
        'notes': notes,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'expiresAt': Timestamp.fromDate(DateTime.now().add(const Duration(days: 60))),
      };

  Map<String, dynamic> toUpdateMap() => {
        'farmerName': farmerName,
        'district': district,
        'quantityTonnes': quantityTonnes,
        'pricePerTonne': pricePerTonne,
        'phone': phone,
        'notes': notes,
        'updatedAt': FieldValue.serverTimestamp(),
      };

  double get totalValue => quantityTonnes * pricePerTonne;

  bool get isExpired => DateTime.now().isAfter(expiresAt);
  int get daysUntilExpiry => expiresAt.difference(DateTime.now()).inDays;

  // Build a diff map for the change log
  Map<String, dynamic> diffFrom(StrawListing old) {
    final diff = <String, dynamic>{};
    if (farmerName != old.farmerName) {
      diff['farmerName'] = {'from': old.farmerName, 'to': farmerName};
    }
    if (district != old.district) {
      diff['district'] = {'from': old.district, 'to': district};
    }
    if (quantityTonnes != old.quantityTonnes) {
      diff['quantityTonnes'] = {
        'from': old.quantityTonnes,
        'to': quantityTonnes
      };
    }
    if (pricePerTonne != old.pricePerTonne) {
      diff['pricePerTonne'] = {
        'from': old.pricePerTonne,
        'to': pricePerTonne
      };
    }
    if (phone != old.phone) {
      diff['phone'] = {'from': old.phone, 'to': phone};
    }
    if (notes != old.notes) {
      diff['notes'] = {'from': old.notes ?? '', 'to': notes ?? ''};
    }
    return diff;
  }

  StrawListing copyWith({
    String? farmerName,
    String? district,
    double? quantityTonnes,
    double? pricePerTonne,
    String? phone,
    String? notes,
  }) {
    return StrawListing(
      id: id,
      userId: userId,
      userPhone: userPhone,
      farmerName: farmerName ?? this.farmerName,
      district: district ?? this.district,
      quantityTonnes: quantityTonnes ?? this.quantityTonnes,
      pricePerTonne: pricePerTonne ?? this.pricePerTonne,
      phone: phone ?? this.phone,
      notes: notes ?? this.notes,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
      expiresAt: expiresAt,
    );
  }
}
