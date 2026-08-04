import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../services/auth_service.dart';
import '../../l10n/app_localizations.dart';

class OTPScreen extends StatefulWidget {
  final String phone;
  final String verificationId;
  final int? initialResendToken;

  const OTPScreen({
    super.key,
    required this.phone,
    required this.verificationId,
    this.initialResendToken,
  });

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final _otpCtrl = TextEditingController();
  late String _verificationId;
  int? _resendToken;
  Timer? _cooldownTimer;
  int _resendCooldown = 0;
  bool _loading = false;
  bool _resending = false;
  bool _success = false;
  String? _error;
  String? _info;

  bool get _canResend => _resendCooldown == 0 && !_resending && !_loading;

  @override
  void initState() {
    super.initState();
    _verificationId = widget.verificationId;
    _resendToken = widget.initialResendToken;
    _startResendCooldown();
  }

  void _startResendCooldown([int seconds = 30]) {
    _cooldownTimer?.cancel();
    setState(() => _resendCooldown = seconds);
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_resendCooldown <= 1) {
        timer.cancel();
        setState(() => _resendCooldown = 0);
      } else {
        setState(() => _resendCooldown -= 1);
      }
    });
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    _otpCtrl.dispose();
    super.dispose();
  }

  Future<void> _verify(String code) async {
    if (code.length < 6 || _loading || _success) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final user = await AuthService.instance.verifyOTP(
        verificationId: _verificationId,
        smsCode: code,
      );

      if (user != null && mounted) {
        await _handleVerifiedSuccess();
      } else {
        setState(() {
          _error = 'Verification failed. Please try again.';
          _loading = false;
        });
      }
    } on Exception catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
      });
    }
  }

  Future<void> _handleVerifiedSuccess() async {
    final l10n = AppLocalizations.of(context)!;
    if (!mounted) return;
    setState(() {
      _success = true;
      _loading = false;
      _error = null;
      _info = l10n.otpVerifiedOpening;
    });

    await Future.delayed(const Duration(milliseconds: 550));
    if (!mounted) return;

    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  Future<void> _resendOTP() async {
    if (!_canResend) return;

    setState(() {
      _resending = true;
      _error = null;
      _info = null;
    });

    await AuthService.instance.sendOTP(
      phoneNumber: widget.phone,
      forceResendingToken: _resendToken,
      onCodeSent: (verificationId, resendToken) {
        if (!mounted) return;
        setState(() {
          _verificationId = verificationId;
          _resendToken = resendToken;
          _resending = false;
          _info = 'New OTP sent to ${widget.phone}';
        });
        _startResendCooldown();
      },
      onError: (msg) {
        if (!mounted) return;
        setState(() {
          _resending = false;
          _error = msg;
        });
      },
      onAutoVerified: (credential) async {
        final user = await AuthService.instance.signInWithCredential(credential);
        if (user != null) {
          await _handleVerifiedSuccess();
        }
      },
      onTimeout: (verificationId) {
        if (!mounted) return;
        setState(() {
          _verificationId = verificationId;
          _resending = false;
          _info = 'Auto-retrieval timed out. Enter OTP manually.';
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pinTheme = PinTheme(
      width: 52,
      height: 58,
      textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
    );

    final focusedTheme = PinTheme(
      width: 52,
      height: 58,
      textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green.shade700, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.verifyOtpTitle),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),

            Text(
              l10n.enter6DigitCode,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.sentToPhone(widget.phone),
              style:
                  TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
            const SizedBox(height: 40),

            // OTP boxes using pinput
            Center(
              child: Pinput(
                controller: _otpCtrl,
                length: 6,
                defaultPinTheme: pinTheme,
                focusedPinTheme: focusedTheme,
                onCompleted: _verify,
                enabled: !_loading && !_success,
                autofocus: true,
              ),
            ),

            if (_success) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green.shade200, width: 0.5),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green.shade700, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.otpVerifiedSuccess,
                        style: TextStyle(color: Colors.green.shade700, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            if (_error != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border:
                      Border.all(color: Colors.red.shade200, width: 0.5),
                ),
                child: Row(children: [
                  Icon(Icons.error_outline,
                      color: Colors.red.shade700, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(_error!,
                        style: TextStyle(
                            color: Colors.red.shade700, fontSize: 13)),
                  ),
                ]),
              ),
            ],

            if (_info != null) ...[
              const SizedBox(height: 12),
              Text(
                _info!,
                style: TextStyle(color: Colors.green.shade700, fontSize: 13),
              ),
            ],

            const SizedBox(height: 32),

            // Verify button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: _loading
                    || _success
                    ? null
                    : () => _verify(_otpCtrl.text),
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
                    : Text(l10n.verifyContinue,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),

            const SizedBox(height: 20),

            // Resend
            Center(
              child: Column(
                children: [
                  TextButton(
                    onPressed: _canResend && !_success ? _resendOTP : null,
                    child: Text(
                      _resending
                          ? l10n.sending
                          : _resendCooldown > 0
                              ? l10n.resendOtpIn(_resendCooldown)
                              : l10n.resendOtp,
                      style: TextStyle(color: Colors.green.shade700),
                    ),
                  ),
                  TextButton(
                    onPressed: _success ? null : () => Navigator.pop(context),
                    child: Text(
                      l10n.wrongNumberGoBack,
                      style: TextStyle(color: Colors.green.shade700),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
