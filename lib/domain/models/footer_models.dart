class PopularSearch {
  const PopularSearch({
    required this.label,
    required this.targetCategory,
  });

  final String label;
  final String targetCategory;
}

class FooterCategoryLink {
  const FooterCategoryLink({
    required this.label,
    required this.category,
  });

  final String label;
  final String category;
}

class GuideSpan {
  const GuideSpan({
    required this.text,
    this.bold = false,
    this.isLink = false,
  });

  final String text;
  final bool bold;
  final bool isLink;
}

enum GuideBlockType { heading, subheading, paragraph, bulletItem }

class FooterGuideBlock {
  const FooterGuideBlock({
    required this.type,
    required this.spans,
  });

  final GuideBlockType type;
  final List<GuideSpan> spans;
}
