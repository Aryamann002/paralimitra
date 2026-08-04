import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/deal.dart';
import '../models/deal_request.dart';
import '../models/straw_listing.dart';
import '../models/machine_rental.dart';
import '../models/change_log.dart';
import '../models/user_rating_summary.dart';
import '../services/auth_service.dart';

class FirestoreService {
  static final FirestoreService instance = FirestoreService._();
  FirestoreService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── Helper ────────────────────────────────────
  String get _uid => AuthService.instance.uid ?? '';
  String get _phone =>
      AuthService.instance.currentUser?.phoneNumber ?? '';

  void _requireSignedIn() {
    if (_uid.isEmpty) {
      throw Exception('Please sign in again to continue.');
    }
  }

  Exception _dbException(Object e) {
    if (e is FirebaseException) {
      switch (e.code) {
        case 'permission-denied':
          return Exception('Permission denied by Firestore rules.');
        case 'failed-precondition':
          return Exception('Missing Firestore index. Create it from Firebase console logs.');
        case 'unavailable':
          return Exception('Firestore temporarily unavailable. Please try again.');
      }
      return Exception(e.message ?? 'Firestore request failed.');
    }
    if (e is Exception) {
      return e;
    }
    return Exception('Database request failed. Please try again.');
  }

  Future<void> _addLog({
    required String collection,
    required String docId,
    required LogAction action,
    required Map<String, dynamic> changes,
  }) async {
    await _db
        .collection(collection)
        .doc(docId)
        .collection('logs')
        .add(ChangeLog(
          id: '',
          userId: _uid,
          action: action,
          changes: changes,
          timestamp: DateTime.now(),
        ).toFirestore());
  }

  // ════════════════════════════════════════════
  // STRAW LISTINGS
  // ════════════════════════════════════════════

  // Real-time stream of all listings (expired listings filtered out for buyers)
  Stream<List<StrawListing>> strawListingsStream() {
    return _db
        .collection('straw_listings')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) {
          final now = DateTime.now();
          return s.docs
              .map(StrawListing.fromFirestore)
              .where((l) => l.expiresAt.isAfter(now))
              .toList();
        });
  }

  // Real-time stream of current user's own listings
  Stream<List<StrawListing>> myStrawListingsStream() {
    if (_uid.isEmpty) return Stream.value(const <StrawListing>[]);
    return _db
        .collection('straw_listings')
        .where('userId', isEqualTo: _uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map(StrawListing.fromFirestore).toList());
  }

  Future<void> createStrawListing(StrawListing listing) async {
    try {
      _requireSignedIn();
      final ref = await _db
          .collection('straw_listings')
          .add(listing.toFirestore());
      await _addLog(
        collection: 'straw_listings',
        docId: ref.id,
        action: LogAction.created,
        changes: {
          'farmerName': listing.farmerName,
          'district': listing.district,
          'quantityTonnes': listing.quantityTonnes,
          'pricePerTonne': listing.pricePerTonne,
          'phone': listing.phone,
        },
      );
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Future<void> updateStrawListing(
      StrawListing updated, StrawListing old) async {
    try {
      _requireSignedIn();
      final diff = updated.diffFrom(old);
      if (diff.isEmpty) return;
      await _db
          .collection('straw_listings')
          .doc(updated.id)
          .update(updated.toUpdateMap());
      await _addLog(
        collection: 'straw_listings',
        docId: updated.id,
        action: LogAction.edited,
        changes: diff,
      );
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Future<void> deleteStrawListing(StrawListing listing) async {
    try {
      _requireSignedIn();
      // Log deletion before deleting
      await _addLog(
        collection: 'straw_listings',
        docId: listing.id,
        action: LogAction.deleted,
        changes: {
          'farmerName': listing.farmerName,
          'quantityTonnes': listing.quantityTonnes,
          'pricePerTonne': listing.pricePerTonne,
        },
      );
      await _db.collection('straw_listings').doc(listing.id).delete();
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Future<void> renewStrawListing(StrawListing listing) async {
    try {
      _requireSignedIn();
      final newExpiry = DateTime.now().add(const Duration(days: 60));
      await _db.collection('straw_listings').doc(listing.id).update({
        'expiresAt': Timestamp.fromDate(newExpiry),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await _addLog(
        collection: 'straw_listings',
        docId: listing.id,
        action: LogAction.edited,
        changes: {'expiresAt': {'from': listing.expiresAt.toIso8601String(), 'to': newExpiry.toIso8601String()}},
      );
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Stream<List<ChangeLog>> strawLogsStream(String listingId) {
    return _db
        .collection('straw_listings')
        .doc(listingId)
        .collection('logs')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((s) => s.docs.map(ChangeLog.fromFirestore).toList());
  }

  // ════════════════════════════════════════════
  // MACHINE RENTALS
  // ════════════════════════════════════════════

  Stream<List<MachineRental>> machineRentalsStream({String? type}) {
    Query<Map<String, dynamic>> q = _db.collection('machine_rentals');
    if (type != null && type != 'All') {
      q = q.where('machineType', isEqualTo: type);
    }
    return q
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) {
          final now = DateTime.now();
          return s.docs
              .map(MachineRental.fromFirestore)
              .where((r) => r.expiresAt.isAfter(now))
              .toList();
        });
  }

  Stream<List<MachineRental>> myMachineRentalsStream() {
    if (_uid.isEmpty) return Stream.value(const <MachineRental>[]);
    return _db
        .collection('machine_rentals')
        .where('userId', isEqualTo: _uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map(MachineRental.fromFirestore).toList());
  }

  Future<void> createMachineRental(MachineRental rental) async {
    try {
      _requireSignedIn();
      final ref = await _db
          .collection('machine_rentals')
          .add(rental.toFirestore());
      await _addLog(
        collection: 'machine_rentals',
        docId: ref.id,
        action: LogAction.created,
        changes: {
          'machineType': rental.machineType,
          'district': rental.district,
          'pricePerAcre': rental.pricePerAcre,
          'ownerName': rental.ownerName,
        },
      );
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Future<void> updateMachineRental(
      MachineRental updated, MachineRental old) async {
    try {
      _requireSignedIn();
      final diff = updated.diffFrom(old);
      if (diff.isEmpty) return;
      await _db
          .collection('machine_rentals')
          .doc(updated.id)
          .update(updated.toUpdateMap());
      await _addLog(
        collection: 'machine_rentals',
        docId: updated.id,
        action: LogAction.edited,
        changes: diff,
      );
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Future<void> deleteMachineRental(MachineRental rental) async {
    try {
      _requireSignedIn();
      await _addLog(
        collection: 'machine_rentals',
        docId: rental.id,
        action: LogAction.deleted,
        changes: {
          'machineType': rental.machineType,
          'district': rental.district,
          'pricePerAcre': rental.pricePerAcre,
        },
      );
      await _db.collection('machine_rentals').doc(rental.id).delete();
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Future<void> renewMachineRental(MachineRental rental) async {
    try {
      _requireSignedIn();
      final newExpiry = DateTime.now().add(const Duration(days: 60));
      await _db.collection('machine_rentals').doc(rental.id).update({
        'expiresAt': Timestamp.fromDate(newExpiry),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await _addLog(
        collection: 'machine_rentals',
        docId: rental.id,
        action: LogAction.edited,
        changes: {'expiresAt': {'from': rental.expiresAt.toIso8601String(), 'to': newExpiry.toIso8601String()}},
      );
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Stream<List<ChangeLog>> machineLogsStream(String rentalId) {
    return _db
        .collection('machine_rentals')
        .doc(rentalId)
        .collection('logs')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((s) => s.docs.map(ChangeLog.fromFirestore).toList());
  }

  // ════════════════════════════════════════════
  // BUYER APPLICATIONS
  // ════════════════════════════════════════════

  Future<void> applyToStrawListing(
    StrawListing listing, {
    required double requestedTonnes,
  }) {
    return _applyToListing(
      listingType: 'straw',
      listingId: listing.id,
      sellerId: listing.userId,
      sellerPhone: listing.userPhone,
      extraData: {
        'requestedTonnes': requestedTonnes,
        'pricePerTonne': listing.pricePerTonne,
      },
    );
  }

  Future<void> applyToMachineRental(MachineRental rental) {
    return _applyToListing(
      listingType: 'machine',
      listingId: rental.id,
      sellerId: rental.userId,
      sellerPhone: rental.userPhone,
      extraData: {
        'machineType': rental.machineType,
        'pricePerAcre': rental.pricePerAcre,
      },
    );
  }

  Future<void> _applyToListing({
    required String listingType,
    required String listingId,
    required String sellerId,
    required String sellerPhone,
    required Map<String, dynamic> extraData,
  }) async {
    try {
      _requireSignedIn();
      if (_uid == sellerId) {
        throw Exception('You cannot apply to your own listing.');
      }

      final requestId = '${listingType}_${listingId}_$_uid';
      final ref = _db.collection('deal_requests').doc(requestId);

      await _db.runTransaction((tx) async {
        final snap = await tx.get(ref);
        if (snap.exists) {
          final status = (snap.data() ?? {})['status'] as String? ?? 'pending';
          if (status == 'pending') {
            throw Exception('You have already applied for this listing.');
          }
          throw Exception(
              'Your previous application was $status. Contact the seller directly.');
        }
        tx.set(ref, {
          'listingType': listingType,
          'listingId': listingId,
          'sellerId': sellerId,
          'sellerPhone': sellerPhone,
          'buyerId': _uid,
          'buyerPhone': _phone,
          'status': 'pending',
          ...extraData,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
      });
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Stream<List<DealRequest>> incomingDealRequestsStream() {
    if (_uid.isEmpty) return Stream.value(const <DealRequest>[]);
    return _db
        .collection('deal_requests')
        .where('sellerId', isEqualTo: _uid)
        .snapshots()
        .map((s) {
          final list = s.docs.map(DealRequest.fromFirestore).toList();
          list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
          return list;
        });
  }

  Stream<List<DealRequest>> myDealRequestsStream() {
    if (_uid.isEmpty) return Stream.value(const <DealRequest>[]);
    return _db
        .collection('deal_requests')
        .where('buyerId', isEqualTo: _uid)
        .snapshots()
        .map((s) {
          final list = s.docs.map(DealRequest.fromFirestore).toList();
          list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
          return list;
        });
  }

  Future<void> acceptDealRequest(DealRequest request) async {
    await _setDealRequestStatus(request, 'accepted');
  }

  Future<void> rejectDealRequest(DealRequest request) async {
    await _setDealRequestStatus(request, 'rejected');
  }

  Future<void> cancelDealRequest(DealRequest request) async {
    try {
      _requireSignedIn();
      if (request.buyerId != _uid) {
        throw Exception('Only buyer can cancel this request.');
      }
      if (request.status != 'pending') {
        throw Exception('Only pending requests can be cancelled.');
      }

      await _db.collection('deal_requests').doc(request.id).update({
        'status': 'cancelled',
        'resolvedBy': _uid,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Future<void> _setDealRequestStatus(DealRequest request, String nextStatus) async {
    try {
      _requireSignedIn();
      if (request.sellerId != _uid) {
        throw Exception('Only seller can update this request.');
      }
      if (request.status != 'pending') {
        throw Exception('This request is already ${request.status}.');
      }

      await _db.collection('deal_requests').doc(request.id).update({
        'status': nextStatus,
        'resolvedBy': _uid,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  // ════════════════════════════════════════════
  // DEALS + RATINGS
  // ════════════════════════════════════════════

  Future<Deal> completeStrawDeal(StrawListing listing) {
    return _completeDeal(
      listingType: 'straw',
      listingId: listing.id,
      sellerId: listing.userId,
      sellerPhone: listing.userPhone,
    );
  }

  Future<Deal> completeMachineDeal(MachineRental rental) {
    return _completeDeal(
      listingType: 'machine',
      listingId: rental.id,
      sellerId: rental.userId,
      sellerPhone: rental.userPhone,
    );
  }

  Future<Deal> _completeDeal({
    required String listingType,
    required String listingId,
    required String sellerId,
    required String sellerPhone,
  }) async {
    try {
      _requireSignedIn();
      if (_uid == sellerId) {
        throw Exception('Owner cannot mark own listing as completed by buyer.');
      }

      // Deterministic ID prevents duplicate deals from concurrent taps.
      final dealId = '${listingType}_${listingId}_$_uid';
      final ref = _db.collection('deals').doc(dealId);

      await _db.runTransaction((tx) async {
        final snap = await tx.get(ref);
        if (snap.exists) return;
        tx.set(ref, Deal(
          id: '',
          listingType: listingType,
          listingId: listingId,
          sellerId: sellerId,
          sellerPhone: sellerPhone,
          buyerId: _uid,
          buyerPhone: _phone,
          completedBy: _uid,
          createdAt: DateTime.now(),
          completedAt: DateTime.now(),
        ).toFirestore());
      });

      return Deal.fromFirestore(await ref.get());
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Future<void> submitDealRating({
    required Deal deal,
    required int stars,
    String? comment,
  }) async {
    try {
      _requireSignedIn();
      if (stars < 1 || stars > 5) {
        throw Exception('Please select a rating between 1 and 5 stars.');
      }

      final isBuyer = _uid == deal.buyerId;
      final isSeller = _uid == deal.sellerId;
      if (!isBuyer && !isSeller) {
        throw Exception('You are not part of this deal.');
      }

      final rateeId = isBuyer ? deal.sellerId : deal.buyerId;
      final rateePhone = isBuyer ? deal.sellerPhone : deal.buyerPhone;

      final reviewRef = _db
          .collection('deals')
          .doc(deal.id)
          .collection('reviews')
          .doc(_uid);

      final summaryRef = _db.collection('user_ratings').doc(rateeId);

      // Both writes are inside a single transaction so a failure leaves no
      // orphan review doc and the summary stays consistent.
      await _db.runTransaction((tx) async {
        final existing = await tx.get(reviewRef);
        if (existing.exists) {
          throw Exception('You have already rated this deal.');
        }

        final snap = await tx.get(summaryRef);
        final d = snap.data() ?? const <String, dynamic>{};
        final oldCount = (d['count'] as num?)?.toInt() ?? 0;
        final oldTotal = (d['totalStars'] as num?)?.toDouble() ?? 0;
        final nextCount = oldCount + 1;
        final nextTotal = oldTotal + stars;
        final nextAvg = nextTotal / nextCount;

        tx.set(reviewRef, {
          'raterId': _uid,
          'raterPhone': _phone,
          'rateeId': rateeId,
          'rateePhone': rateePhone,
          'stars': stars,
          'comment': (comment ?? '').trim(),
          'createdAt': FieldValue.serverTimestamp(),
        });

        tx.set(summaryRef, {
          'userPhone': rateePhone,
          'count': nextCount,
          'totalStars': nextTotal,
          'average': nextAvg,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      });
    } on Exception catch (e) {
      throw _dbException(e);
    }
  }

  Stream<UserRatingSummary> userRatingSummaryStream(String userId) {
    return _db.collection('user_ratings').doc(userId).snapshots().map((doc) {
      if (!doc.exists) return UserRatingSummary.empty(userId);
      return UserRatingSummary.fromFirestore(doc);
    });
  }
}
