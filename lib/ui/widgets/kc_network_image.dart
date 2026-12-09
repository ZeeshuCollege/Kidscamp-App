import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../theme/kidscamp_theme.dart';

class KcImageConfig {
  /// Allows widget tests to disable real HTTP image fetching deterministically.
  static bool disableNetworkImages = false;
}

class KcNetworkImage extends StatelessWidget {
  const KcNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.width,
    this.height,
    this.placeholderColor = KidsCampColors.surfaceInput,
    this.semanticLabel,
    this.fallback,
  });

  final String url;
  final BoxFit fit;
  final Alignment alignment;
  final double? width;
  final double? height;
  final Color placeholderColor;
  final String? semanticLabel;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final fallbackWidget = fallback ??
        Container(
          width: width,
          height: height,
          color: placeholderColor,
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_outlined,
            color: KidsCampColors.textLight,
            size: 24,
          ),
        );

    if (KcImageConfig.disableNetworkImages || url.isEmpty) {
      return fallbackWidget;
    }

    if (url.toLowerCase().endsWith('.svg')) {
      return SvgPicture.network(
        url,
        width: width,
        height: height,
        fit: fit,
        semanticsLabel: semanticLabel,
        errorBuilder: (_, _, _) => fallbackWidget,
        placeholderBuilder: (_) => fallback != null
            ? fallbackWidget
            : Container(
                width: width,
                height: height,
                color: placeholderColor,
              ),
      );
    }

    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      fadeInDuration: const Duration(milliseconds: 180),
      placeholder: (_, _) => Container(
        width: width,
        height: height,
        color: placeholderColor,
      ),
      errorWidget: (_, _, _) => fallback ??
          Container(
            width: width,
            height: height,
            color: placeholderColor,
            alignment: Alignment.center,
            child: const Icon(
              Icons.broken_image_outlined,
              color: KidsCampColors.textLight,
              size: 22,
            ),
          ),
    );
  }
}
