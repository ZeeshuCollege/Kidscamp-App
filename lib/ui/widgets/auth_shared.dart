import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import 'kidscamp_logo.dart';

class AuthCardScaffold extends StatelessWidget {
  const AuthCardScaffold({
    super.key,
    required this.headline,
    required this.subheadline,
    required this.child,
  });

  final String headline;
  final String subheadline;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Color(0xFFFEEBF3),
            Color(0xFFFEF6F0),
          ],
        ),
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Material(
              color: KidsCampColors.surfaceWhite,
              elevation: 3,
              shadowColor: Colors.black.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(2),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  MyntraAuthPromoBanner(
                    headline: headline,
                    subheadline: subheadline,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
                    child: child,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MobileNumberField extends StatelessWidget {
  const MobileNumberField({
    super.key,
    required this.controller,
    this.hasError = false,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final bool hasError;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        border: Border.all(
          color: hasError ? KidsCampColors.pink : KidsCampColors.borderInput,
        ),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '+91',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: KidsCampColors.textLight,
              ),
            ),
          ),
          Container(
            width: 1,
            height: 20,
            color: KidsCampColors.borderInput,
          ),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              style: const TextStyle(
                fontSize: 14,
                color: KidsCampColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Mobile Number*',
                hintStyle: TextStyle(
                  fontSize: 13.5,
                  color: KidsCampColors.textLight,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 12),
                isDense: true,
              ),
              onChanged: onChanged,
              onSubmitted: onSubmitted,
            ),
          ),
        ],
      ),
    );
  }
}

class MyntraAuthPromoBanner extends StatelessWidget {
  const MyntraAuthPromoBanner({
    super.key,
    required this.headline,
    required this.subheadline,
  });

  final String headline;
  final String subheadline;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            KidsCampColors.couponGradStart,
            KidsCampColors.couponGradEnd,
          ],
        ),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const KidsCampWordmark(
                  fontSize: 16,
                  logoWidth: 26,
                  logoHeight: 24,
                ),
                const SizedBox(height: 10),
                Text(
                  headline,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: KidsCampColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subheadline,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: KidsCampColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: KidsCampColors.pink.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              children: const <Widget>[
                Icon(
                  Icons.local_offer_outlined,
                  color: KidsCampColors.pink,
                  size: 22,
                ),
                SizedBox(height: 2),
                Text(
                  'KIDSCAMP500',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                    color: KidsCampColors.pink,
                    letterSpacing: 0.4,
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

class GoogleLogoMark extends StatelessWidget {
  const GoogleLogoMark({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _GoogleLogoPainter(),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24.0;
    canvas.save();
    canvas.scale(s, s);

    final rect = const Rect.fromLTWH(2, 2, 20, 20);
    const stroke = 3.6;

    Paint arcPaint(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    // Red top arc
    canvas.drawArc(rect, -2.55, 1.85, false, arcPaint(const Color(0xFFEA4335)));
    // Yellow left arc
    canvas.drawArc(rect, 2.55, 1.18, false, arcPaint(const Color(0xFFFBBC05)));
    // Green bottom arc
    canvas.drawArc(rect, 0.88, 1.67, false, arcPaint(const Color(0xFF34A853)));
    // Blue right arc
    canvas.drawArc(rect, -0.05, 0.95, false, arcPaint(const Color(0xFF4285F4)));

    // Blue horizontal bar
    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;
    canvas.drawRect(const Rect.fromLTWH(12, 10.3, 10, 3.5), barPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GoogleAuthButton extends StatelessWidget {
  const GoogleAuthButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: KidsCampColors.textPrimary,
          side: const BorderSide(color: KidsCampColors.borderInput),
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const GoogleLogoMark(size: 18),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: KidsCampColors.textPrimary,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Expanded(child: Divider(color: KidsCampColors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: KidsCampColors.textMuted,
              letterSpacing: 0.8,
            ),
          ),
        ),
        const Expanded(child: Divider(color: KidsCampColors.border)),
      ],
    );
  }
}

class MyntraTermsNotice extends StatelessWidget {
  const MyntraTermsNotice({super.key, required this.onTapPolicy});

  final VoidCallback onTapPolicy;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: <Widget>[
        const Text(
          'By continuing, I agree to the ',
          style: TextStyle(fontSize: 12, color: KidsCampColors.textSecondary),
        ),
        InkWell(
          onTap: onTapPolicy,
          child: const Text(
            'Terms of Use',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: KidsCampColors.pink,
            ),
          ),
        ),
        const Text(
          ' & ',
          style: TextStyle(fontSize: 12, color: KidsCampColors.textSecondary),
        ),
        InkWell(
          onTap: onTapPolicy,
          child: const Text(
            'Privacy Policy',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: KidsCampColors.pink,
            ),
          ),
        ),
      ],
    );
  }
}

Future<void> showGoogleSignInDialog(
  BuildContext context, {
  required KidsCampStore store,
}) {
  final nameCtrl = TextEditingController(text: 'Aarav Sharma');
  final emailCtrl = TextEditingController(text: 'aarav.sharma@gmail.com');
  String? error;

  return showDialog<void>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setModalState) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        title: Row(
          children: const <Widget>[
            GoogleLogoMark(size: 20),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Continue with Google',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: KidsCampColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Choose or enter your Google account to continue to KidsCamp.',
                style: TextStyle(
                  fontSize: 12.5,
                  color: KidsCampColors.textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Google Name',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Google Email',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              if (error != null) ...<Widget>[
                const SizedBox(height: 8),
                Text(
                  error!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: KidsCampColors.pink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text(
              'CANCEL',
              style: TextStyle(color: KidsCampColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final name = nameCtrl.text.trim();
              final email = emailCtrl.text.trim();
              if (name.isEmpty || !email.contains('@')) {
                setModalState(() {
                  error = 'Please enter a valid name and Google email';
                });
                return;
              }
              Navigator.of(ctx).pop();
              store.signInWithGoogle(name: name, email: email);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: KidsCampColors.pinkCta,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text(
              'CONTINUE',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    ),
  );
}
