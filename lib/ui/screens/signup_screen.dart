import 'package:flutter/material.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import '../widgets/auth_shared.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key, required this.store});

  final KidsCampStore store;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _mobileCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  bool _obscurePassword = true;
  String _gender = 'Female';
  String? _error;

  @override
  void dispose() {
    _mobileCtrl.dispose();
    _passwordCtrl.dispose();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _handleCreateAccount() {
    final mobile = _mobileCtrl.text.trim();
    final password = _passwordCtrl.text;
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();

    if (!RegExp(r'^[0-9]{10}$').hasMatch(mobile)) {
      setState(() => _error = 'Please enter a valid 10-digit mobile number');
      return;
    }
    if (password.length < 6) {
      setState(() => _error = 'Password must be at least 6 characters');
      return;
    }
    if (name.isEmpty) {
      setState(() => _error = 'Please enter your full name');
      return;
    }
    if (email.isNotEmpty && !email.contains('@')) {
      setState(() => _error = 'Please enter a valid email address');
      return;
    }

    setState(() => _error = null);
    widget.store.signupWithDetails(
      mobile: mobile,
      name: name,
      email: email,
      gender: _gender,
    );
  }

  InputDecoration _fieldDecoration(String hint, {Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 13.5,
        color: KidsCampColors.textLight,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(2),
        borderSide: const BorderSide(color: KidsCampColors.borderInput),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(2),
        borderSide: const BorderSide(color: KidsCampColors.borderInput),
      ),
      isDense: true,
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthCardScaffold(
      headline: 'Sign up & get FLAT ₹500 OFF',
      subheadline: 'Exclusive welcome coupon on orders above ₹1,999',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Complete your sign up',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: KidsCampColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Create a new KidsCamp account',
            style: TextStyle(
              fontSize: 13,
              color: KidsCampColors.textSecondary,
            ),
          ),
          const SizedBox(height: 18),
          MobileNumberField(controller: _mobileCtrl),
          const SizedBox(height: 14),
          TextField(
            controller: _passwordCtrl,
            obscureText: _obscurePassword,
            style: const TextStyle(
              fontSize: 14,
              color: KidsCampColors.textPrimary,
            ),
            decoration: _fieldDecoration(
              'Create Password*',
              suffixIcon: IconButton(
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 20,
                  color: KidsCampColors.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _nameCtrl,
            textCapitalization: TextCapitalization.words,
            style: const TextStyle(
              fontSize: 14,
              color: KidsCampColors.textPrimary,
            ),
            decoration: _fieldDecoration('Full Name*'),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(
              fontSize: 14,
              color: KidsCampColors.textPrimary,
            ),
            decoration: _fieldDecoration('Email (Optional)'),
          ),
          const SizedBox(height: 16),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 8,
            children: <Widget>[
              const Text(
                'Select Gender:',
                style: TextStyle(
                  fontSize: 13,
                  color: KidsCampColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ...<String>['Female', 'Male'].map((g) {
                final selected = _gender == g;
                return InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => setState(() => _gender = g),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? KidsCampColors.pink.withValues(alpha: 0.08)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected
                            ? KidsCampColors.pink
                            : KidsCampColors.borderInput,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        if (selected) ...<Widget>[
                          const Icon(
                            Icons.check,
                            size: 14,
                            color: KidsCampColors.pink,
                          ),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          g,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? KidsCampColors.pink
                                : KidsCampColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
          if (_error != null) ...<Widget>[
            const SizedBox(height: 10),
            Text(
              _error!,
              style: const TextStyle(
                fontSize: 12,
                color: KidsCampColors.pink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 16),
          MyntraTermsNotice(
            onTapPolicy: () => widget.store.notify(
              'KidsCamp Terms of Use & Privacy Policy',
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _handleCreateAccount,
              style: KidsCampButtons.pink(radius: 2),
              child: const Text(
                'CREATE ACCOUNT',
                style: TextStyle(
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
            label: 'Sign up with Google',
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
                  'Already have an account? ',
                  style: TextStyle(
                    fontSize: 13,
                    color: KidsCampColors.textSecondary,
                  ),
                ),
                InkWell(
                  onTap: () => widget.store.navigate(const AppRoute.login()),
                  child: const Text(
                    'Login',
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
        ],
      ),
    );
  }
}
