import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import '../widgets/auth_shared.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.store});

  final KidsCampStore store;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _mobileCtrl = TextEditingController();
  final TextEditingController _otpCtrl = TextEditingController();
  bool _otpStep = false;
  String? _error;

  @override
  void dispose() {
    _mobileCtrl.dispose();
    _otpCtrl.dispose();
    super.dispose();
  }

  void _handleContinue() {
    final mobile = _mobileCtrl.text.trim();
    if (!RegExp(r'^[0-9]{10}$').hasMatch(mobile)) {
      setState(() => _error = 'Please enter a valid 10-digit mobile number');
      return;
    }
    setState(() {
      _error = null;
      _otpStep = true;
    });
    widget.store.notify('OTP sent to +91 $mobile (Demo OTP: 1234)');
  }

  void _handleVerifyOtp() {
    if (_otpCtrl.text.trim().length < 4) {
      setState(() => _error = 'Please enter the 4-digit OTP (e.g. 1234)');
      return;
    }
    setState(() => _error = null);
    widget.store.loginWithMobile(_mobileCtrl.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AuthCardScaffold(
      headline: 'FLAT ₹300 OFF + Free Shipping',
      subheadline: 'On your first KidsCamp order with code KIDSCAMP500',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6,
            children: <Widget>[
              const Text(
                'Login',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: KidsCampColors.textPrimary,
                ),
              ),
              const Text(
                'or',
                style: TextStyle(
                  fontSize: 15,
                  color: KidsCampColors.textSecondary,
                ),
              ),
              InkWell(
                onTap: () => widget.store.navigate(const AppRoute.signup()),
                child: const Text(
                  'Signup',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: KidsCampColors.pink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (!_otpStep)
            MobileNumberField(
              controller: _mobileCtrl,
              hasError: _error != null,
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
              onSubmitted: (_) => _handleContinue(),
            )
          else ...<Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Expanded(
                  child: Text(
                    'Verify with OTP sent to +91 ${_mobileCtrl.text.trim()}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: KidsCampColors.textSecondary,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => setState(() {
                    _otpStep = false;
                    _otpCtrl.clear();
                    _error = null;
                  }),
                  child: const Text(
                    'CHANGE',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: KidsCampColors.pink,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _otpCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(4),
              ],
              decoration: InputDecoration(
                hintText: 'Enter 4-digit OTP (Demo: 1234)',
                hintStyle: const TextStyle(
                  fontSize: 13,
                  color: KidsCampColors.textLight,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(2),
                  borderSide: const BorderSide(
                    color: KidsCampColors.borderInput,
                  ),
                ),
                isDense: true,
              ),
              onSubmitted: (_) => _handleVerifyOtp(),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () => widget.store.notify(
                  'OTP resent to +91 ${_mobileCtrl.text.trim()} (Demo: 1234)',
                ),
                child: const Text(
                  'RESEND OTP',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: KidsCampColors.pink,
                  ),
                ),
              ),
            ),
          ],
          if (_error != null) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: const TextStyle(
                fontSize: 12,
                color: KidsCampColors.pink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 18),
          MyntraTermsNotice(
            onTapPolicy: () => widget.store.notify(
              'KidsCamp Terms of Use & Privacy Policy',
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _otpStep ? _handleVerifyOtp : _handleContinue,
              style: KidsCampButtons.pink(radius: 2),
              child: Text(
                _otpStep ? 'VERIFY & LOGIN' : 'CONTINUE',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const OrDivider(),
          const SizedBox(height: 18),
          GoogleAuthButton(
            label: 'Continue with Google',
            onPressed: () => showGoogleSignInDialog(
              context,
              store: widget.store,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                const Text(
                  'New to KidsCamp? ',
                  style: TextStyle(
                    fontSize: 13,
                    color: KidsCampColors.textSecondary,
                  ),
                ),
                InkWell(
                  onTap: () => widget.store.navigate(const AppRoute.signup()),
                  child: const Text(
                    'Create an Account',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: KidsCampColors.pink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: InkWell(
              onTap: () => widget.store.notify(
                'Need help? Call KidsCamp support: 080-40011450',
              ),
              child: const Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: 12,
                    color: KidsCampColors.textSecondary,
                  ),
                  children: <TextSpan>[
                    TextSpan(text: 'Have trouble logging in? '),
                    TextSpan(
                      text: 'Get help',
                      style: TextStyle(
                        color: KidsCampColors.pink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
