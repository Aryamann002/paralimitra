import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';

class AuthService {
  static final AuthService instance = AuthService._();
  AuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Current Firebase user
  User? get currentUser => _auth.currentUser;

  // Current user UID (null if not logged in)
  String? get uid => _auth.currentUser?.uid;

  String _friendlyAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-phone-number':
        return 'Invalid phone number format.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait and try again.';
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';
      case 'invalid-verification-code':
        return 'Incorrect OTP. Please check and try again.';
      case 'session-expired':
        return 'OTP expired. Please request a new code.';
      default:
        return e.message ?? 'Authentication failed. Please try again.';
    }
  }

  // ── Phone auth: Step 1 — send OTP ─────────────
  Future<void> sendOTP({
    required String phoneNumber,           // e.g. "+919876543210"
    required void Function(String verificationId, int? resendToken) onCodeSent,
    required void Function(String error) onError,
    required void Function(PhoneAuthCredential) onAutoVerified,
    void Function(String verificationId)? onTimeout,
    int? forceResendingToken,
  }) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        timeout: const Duration(seconds: 60),
        forceResendingToken: forceResendingToken,
        verificationCompleted: onAutoVerified,
        verificationFailed: (FirebaseAuthException e) {
          onError(_friendlyAuthError(e));
        },
        codeSent: (String verificationId, int? resendToken) {
          onCodeSent(verificationId, resendToken);
        },
        codeAutoRetrievalTimeout: (verificationId) {
          if (onTimeout != null) {
            onTimeout(verificationId);
          }
        },
      );
    } on FirebaseAuthException catch (e) {
      onError(_friendlyAuthError(e));
    } on Exception {
      onError('Could not send OTP right now. Please try again.');
    }
  }

  // ── Phone auth: Step 2 — verify OTP ──────────
  Future<AppUser?> verifyOTP({
    required String verificationId,
    required String smsCode,
  }) async {
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      return signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw Exception(_friendlyAuthError(e));
    }
  }

  Future<AppUser?> signInWithCredential(PhoneAuthCredential credential) async {
    final result = await _auth.signInWithCredential(credential);
    if (result.user == null) return null;
    return _ensureUserDocument(result.user!);
  }

  // ── Create / fetch user document in Firestore ─
  Future<AppUser> _ensureUserDocument(User firebaseUser) async {
    final ref = _db.collection('users').doc(firebaseUser.uid);
    final snap = await ref.get();

    if (!snap.exists) {
      final user = AppUser(
        uid: firebaseUser.uid,
        phone: firebaseUser.phoneNumber ?? '',
        createdAt: DateTime.now(),
      );
      await ref.set(user.toFirestore());
      return user;
    }

    return AppUser.fromFirestore(snap);
  }

  // ── Update display name ───────────────────────
  Future<void> updateDisplayName(String name) async {
    final u = currentUser;
    if (u == null) return;
    await _db.collection('users').doc(u.uid).update({'displayName': name});
    await u.updateDisplayName(name);
  }

  // ── Fetch user profile ────────────────────────
  Future<AppUser?> fetchCurrentUser() async {
    final u = currentUser;
    if (u == null) return null;
    final snap = await _db.collection('users').doc(u.uid).get();
    if (!snap.exists) return null;
    return AppUser.fromFirestore(snap);
  }

  // ── Sign out ──────────────────────────────────
  Future<void> signOut() => _auth.signOut();
}
