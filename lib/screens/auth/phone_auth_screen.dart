import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../l10n/app_localizations.dart';
import 'otp_screen.dart';

class PhoneAuthScreen extends StatefulWidget {
  const PhoneAuthScreen({super.key});

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  final _phoneCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  String _normalizePhone(String input) {
    final raw = input.trim();
    final digits = raw.replaceAll(RegExp(r'\D'), '');

    // India-first normalization: 10-digit local, 91-prefixed, or explicit +country.
    if (raw.startsWith('+') && digits.length >= 10) {
      return '+$digits';
    }
    if (digits.length == 10) {
      return '+91$digits';
    }
    if (digits.length == 12 && digits.startsWith('91')) {
      return '+$digits';
    }

    throw Exception('Enter a valid mobile number.');
  }

  Future<void> _sendOTP() async {
    String phone;
    try {
      phone = _normalizePhone(_phoneCtrl.text);
    } on Exception catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await AuthService.instance.sendOTP(
        phoneNumber: phone,
        onCodeSent: (verificationId, resendToken) {
          if (!mounted) return;
          setState(() => _loading = false);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => OTPScreen(
                phone: phone,
                verificationId: verificationId,
                initialResendToken: resendToken,
              ),
            ),
          );
        },
        onError: (msg) {
          if (!mounted) return;
          setState(() {
            _error = msg;
            _loading = false;
          });
        },
        onAutoVerified: (credential) async {
          // Pop OTPScreen if it was pushed before auto-verification fired,
          // so it doesn't land on top of MainNav once auth state settles.
          if (mounted && Navigator.canPop(context)) {
            Navigator.popUntil(context, (route) => route.isFirst);
          }
          await AuthService.instance.signInWithCredential(credential);
        },
        onTimeout: (_) {
          if (!mounted) return;
          setState(() => _loading = false);
        },
      );
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 56),

              // Logo / icon
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        Icon(Icons.eco, color: Colors.green.shade800, size: 36),
                  ),
                ),
              ),
              const SizedBox(height: 28),

              Text(
                l10n.phoneWelcome,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.enterMobileToContinue,
                style: TextStyle(
                    color: Colors.grey.shade600, fontSize: 15, height: 1.4),
              ),
              const SizedBox(height: 40),

              // Phone input
              TextField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                maxLength: 15,
                style: const TextStyle(fontSize: 18, letterSpacing: 1.5),
                decoration: InputDecoration(
                  labelText: l10n.mobileNumber,
                  prefixText: '+91  ',
                  prefixStyle: TextStyle(
                      color: Colors.green.shade700,
                      fontWeight: FontWeight.w600,
                      fontSize: 18),
                  counterText: '',
                  errorText: _error,
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide:
                        BorderSide(color: Colors.green.shade700, width: 2),
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onChanged: (_) => setState(() => _error = null),
              ),
              const SizedBox(height: 24),

              // Continue button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: _loading ? null : _sendOTP,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: _loading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2.5))
                      : Text(l10n.sendOtp,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),

              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  l10n.otpAgreement,
                  style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                      height: 1.5),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
