import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/kidscamp_theme.dart';
import 'dashed_border_box.dart';

class CouponSidebar extends StatefulWidget {
  const CouponSidebar({super.key, required this.onNotify});

  final ValueChanged<String> onNotify;

  @override
  State<CouponSidebar> createState() => _CouponSidebarState();
}

class _CouponSidebarState extends State<CouponSidebar> {
  bool _expanded = false;

  Future<void> _copyCode() async {
    try {
      await Clipboard.setData(const ClipboardData(text: 'KIDSCAMP500'));
    } catch (_) {}
    widget.onNotify('Coupon code KIDSCAMP500 copied!');
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 768;

    if (isCompact) {
      return Stack(
        children: <Widget>[
          if (_expanded)
            Positioned(
              left: 12,
              right: 12,
              bottom: 62,
              child: _buildPanel(isCompact: true),
            ),
          Positioned(
            right: 12,
            bottom: 16,
            child: Material(
              color: KidsCampColors.textSecondary,
              borderRadius: BorderRadius.circular(20),
              elevation: 6,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => setState(() => _expanded = !_expanded),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  child: Text(
                    'UPTO ₹500 OFF',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: Color(0xFFFCFCFC),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    final panelWidth = (screenWidth - 44).clamp(280.0, 576.0);
    return Stack(
      children: <Widget>[
        if (_expanded)
          Positioned(
            right: 0,
            bottom: 130,
            width: panelWidth,
            child: _buildPanel(isCompact: false),
          ),
        Positioned(
          right: _expanded ? panelWidth - 1 : 0,
          bottom: 130,
          child: Material(
            color: KidsCampColors.textSecondary,
            child: InkWell(
              onTap: () => setState(() => _expanded = !_expanded),
              child: SizedBox(
                width: 44,
                height: 288,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Icon(
                        _expanded ? Icons.arrow_right : Icons.arrow_left,
                        color: Colors.white,
                        size: 26,
                      ),
                      const SizedBox(height: 10),
                      const Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: RotatedBox(
                            quarterTurns: 3,
                            child: Text(
                              'UPTO ₹500 OFF',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1,
                                color: Color(0xFFFCFCFC),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPanel({required bool isCompact}) {
    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(isCompact ? 6 : 0),
      child: Container(
        constraints: BoxConstraints(minHeight: isCompact ? 0 : 288),
        padding: EdgeInsets.all(isCompact ? 18 : 28),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(isCompact ? 6 : 0),
          gradient: const LinearGradient(
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
            colors: <Color>[
              KidsCampColors.couponGradEnd,
              KidsCampColors.couponGradStart,
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Wrap(
              spacing: 16,
              runSpacing: 14,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const <Widget>[
                    Text(
                      'AVAIL FLAT',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                        color: KidsCampColors.textSecondary,
                      ),
                    ),
                    Text(
                      '₹500 OFF',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: KidsCampColors.couponDark,
                        height: 1.1,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'On your first KidsCamp order above ₹1,999',
                      style: TextStyle(
                        fontSize: 13,
                        color: KidsCampColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'COUPON CODE',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: KidsCampColors.couponDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: _copyCode,
                      child: const DashedBorderBox(
                        color: KidsCampColors.pink,
                        strokeWidth: 1.5,
                        backgroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Text(
                          'KIDSCAMP500',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            letterSpacing: 1,
                            color: KidsCampColors.pink,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Tap to copy',
                      style: TextStyle(
                        fontSize: 11,
                        color: KidsCampColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 12),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
                ),
              ),
              child: Wrap(
                spacing: 14,
                runSpacing: 6,
                alignment: WrapAlignment.spaceBetween,
                children: const <Widget>[
                  Text(
                    'Genuine Products',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    'Try & Buy Available',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    'Easy 14-Day Returns',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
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
