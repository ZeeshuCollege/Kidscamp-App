sealed class HomepageNode {
  const HomepageNode();
}

class HomepageBanner extends HomepageNode {
  const HomepageBanner({
    required this.src,
    required this.targetCategory,
    required this.ratio,
  });

  final String src;
  final String targetCategory;
  final String ratio;

  double get aspectRatio {
    final parts = ratio.split('*');
    if (parts.length == 2) {
      final w = double.tryParse(parts[0]);
      final h = double.tryParse(parts[1]);
      if (w != null && h != null && w > 0 && h > 0) {
        return w / h;
      }
    }
    return 16 / 9;
  }
}

class HomepageContainer extends HomepageNode {
  const HomepageContainer({
    required this.children,
    this.paddingLeft = 50,
    this.paddingRight = 50,
    this.paddingTop = 0,
    this.paddingBottom = 0,
  });

  final List<HomepageNode> children;
  final double paddingLeft;
  final double paddingRight;
  final double paddingTop;
  final double paddingBottom;
}

class HomepageCarousel extends HomepageNode {
  const HomepageCarousel({required this.slides});

  final List<HomepageContainer> slides;
}
