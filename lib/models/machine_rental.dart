import 'package:cloud_firestore/cloud_firestore.dart';

const List<String> kMachineTypes = [
  'Happy Seeder',
  'Super Seeder',
  'Straw Baler',
  'Paddy Straw Chopper',
  'Rotavator',
  'Zero Till Drill',
  'Mulcher',
  'Paddy Straw Reaper Binder',
];

class MachineRental {
  final String id;
  final String userId;
  final String userPhone;
  final String ownerName;
  final String machineType;
  final String district;
  final double pricePerAcre;
  final String phone;
  final bool isAvailable;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime expiresAt;

  const MachineRental({
    required this.id,
    required this.userId,
    required this.userPhone,
    required this.ownerName,
    required this.machineType,
    required this.district,
    required this.pricePerAcre,
    required this.phone,
    required this.isAvailable,
    this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.expiresAt,
  });

  factory MachineRental.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return MachineRental(
      id: doc.id,
      userId: d['userId'] as String? ?? '',
      userPhone: d['userPhone'] as String? ?? '',
      ownerName: d['ownerName'] as String? ?? '',
      machineType: d['machineType'] as String? ?? '',
      district: d['district'] as String? ?? '',
      pricePerAcre: (d['pricePerAcre'] as num?)?.toDouble() ?? 0,
      phone: d['phone'] as String? ?? '',
      isAvailable: d['isAvailable'] as bool? ?? true,
      description: d['description'] as String?,
      createdAt: (d['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (d['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      expiresAt: (d['expiresAt'] as Timestamp?)?.toDate() ??
          DateTime.now().add(const Duration(days: 60)),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'userId': userId,
        'userPhone': userPhone,
        'ownerName': ownerName,
        'machineType': machineType,
        'district': district,
        'pricePerAcre': pricePerAcre,
        'phone': phone,
        'isAvailable': isAvailable,
        'description': description,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'expiresAt': Timestamp.fromDate(DateTime.now().add(const Duration(days: 60))),
      };

  Map<String, dynamic> toUpdateMap() => {
        'ownerName': ownerName,
        'machineType': machineType,
        'district': district,
        'pricePerAcre': pricePerAcre,
        'phone': phone,
        'isAvailable': isAvailable,
        'description': description,
        'updatedAt': FieldValue.serverTimestamp(),
      };

  bool get isExpired => DateTime.now().isAfter(expiresAt);
  int get daysUntilExpiry => expiresAt.difference(DateTime.now()).inDays;

  Map<String, dynamic> diffFrom(MachineRental old) {
    final diff = <String, dynamic>{};
    if (ownerName != old.ownerName) {
      diff['ownerName'] = {'from': old.ownerName, 'to': ownerName};
    }
    if (machineType != old.machineType) {
      diff['machineType'] = {'from': old.machineType, 'to': machineType};
    }
    if (district != old.district) {
      diff['district'] = {'from': old.district, 'to': district};
    }
    if (pricePerAcre != old.pricePerAcre) {
      diff['pricePerAcre'] = {
        'from': old.pricePerAcre,
        'to': pricePerAcre
      };
    }
    if (phone != old.phone) {
      diff['phone'] = {'from': old.phone, 'to': phone};
    }
    if (isAvailable != old.isAvailable) {
      diff['isAvailable'] = {
        'from': old.isAvailable,
        'to': isAvailable
      };
    }
    if (description != old.description) {
      diff['description'] = {
        'from': old.description ?? '',
        'to': description ?? ''
      };
    }
    return diff;
  }

  MachineRental copyWith({
    String? ownerName,
    String? machineType,
    String? district,
    double? pricePerAcre,
    String? phone,
    bool? isAvailable,
    String? description,
  }) {
    return MachineRental(
      id: id,
      userId: userId,
      userPhone: userPhone,
      ownerName: ownerName ?? this.ownerName,
      machineType: machineType ?? this.machineType,
      district: district ?? this.district,
      pricePerAcre: pricePerAcre ?? this.pricePerAcre,
      phone: phone ?? this.phone,
      isAvailable: isAvailable ?? this.isAvailable,
      description: description ?? this.description,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
      expiresAt: expiresAt,
    );
  }
}
