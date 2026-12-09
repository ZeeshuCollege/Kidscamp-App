import 'package:flutter/material.dart';
import '../../theme/kidscamp_theme.dart';
import 'kc_network_image.dart';

class KidsCampLogoMark extends StatelessWidget {
  const KidsCampLogoMark({
    super.key,
    this.width = 30,
    this.height = 28,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _KidsCampLogoPainter(),
    );
  }
}

class _KidsCampLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 44.0;
    final sy = size.height / 36.0;
    canvas.save();
    canvas.scale(sx, sy);

    final rect = const Rect.fromLTWH(0, 0, 44, 36);

    final paint1 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[
          Color(0xFFFF3F6C),
          Color(0xFFFF527B),
          Color(0xFFFD913C),
        ],
        stops: <double>[0.0, 0.55, 1.0],
      ).createShader(rect);

    final path1 = Path()
      ..moveTo(5, 31)
      ..lineTo(13.5, 6.5)
      ..cubicTo(14.7, 3.2, 19.3, 3.2, 20.5, 6.5)
      ..lineTo(26, 22)
      ..lineTo(31.5, 11.5)
      ..cubicTo(32.9, 8.9, 36.7, 8.9, 38.1, 11.5)
      ..lineTo(42, 19);

    canvas.drawPath(path1, paint1);

    final paint2 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = const LinearGradient(
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
        colors: <Color>[
          Color(0xFFE72744),
          Color(0xFFFF7C2E),
        ],
      ).createShader(rect);

    final path2 = Path()
      ..moveTo(17, 31)
      ..lineTo(22, 17)
      ..lineTo(27.5, 31);

    canvas.drawPath(path2, paint2);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class KidsCampWordmark extends StatelessWidget {
  const KidsCampWordmark({
    super.key,
    this.fontSize = 18,
    this.logoWidth = 30,
    this.logoHeight = 28,
  });

  final double fontSize;
  final double logoWidth;
  final double logoHeight;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        KidsCampLogoMark(width: logoWidth, height: logoHeight),
        const SizedBox(width: 8),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              KidsCampColors.pink,
              KidsCampColors.orangeGradientEnd,
            ],
          ).createShader(bounds),
          child: Text(
            'KidsCamp',
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
              color: Colors.white,
              height: 1.0,
            ),
          ),
        ),
      ],
    );
  }
}

class StudioWordmark extends StatelessWidget {
  const StudioWordmark({super.key, this.fontSize = 20});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: KidsCampColors.textPrimary, width: 1.5),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        'STUDIO',
        style: TextStyle(
          fontSize: fontSize * 0.65,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.6,
          color: KidsCampColors.textPrimary,
        ),
      ),
    );

    return KcNetworkImage(
      url: 'https://constant.myntassets.com/web/assets/img/studio-logo-new.svg',
      width: 96,
      height: 28,
      fit: BoxFit.contain,
      placeholderColor: Colors.transparent,
      semanticLabel: 'KidsCamp Studio',
      fallback: badge,
    );
  }
}
