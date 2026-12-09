import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../data/footer_data.dart';
import '../../domain/models/footer_models.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import 'kc_network_image.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key, required this.store});

  final KidsCampStore store;

  static const List<FooterCategoryLink> _shopLinks = <FooterCategoryLink>[
    FooterCategoryLink(label: 'Men', category: 'men'),
    FooterCategoryLink(label: 'Women', category: 'women'),
    FooterCategoryLink(label: 'Kids', category: 'kids'),
    FooterCategoryLink(label: 'Home', category: 'home'),
    FooterCategoryLink(label: 'Beauty', category: 'beauty'),
    FooterCategoryLink(label: 'Genz', category: 'genz'),
    FooterCategoryLink(label: 'Gift Cards', category: 'home'),
    FooterCategoryLink(label: 'KidsCamp Insider', category: 'women'),
  ];

  static const List<String> _usefulLinks = <String>[
    'Blog',
    'Careers',
    'Site Map',
    'Corporate Information',
    'Whitehat',
    'Cleartrip',
    'KidsCamp Global',
  ];

  static const List<String> _customerPolicies = <String>[
    'Contact Us',
    'FAQ',
    'T&C',
    'Terms Of Use',
    'Track Orders',
    'Shipping',
    'Cancellation',
    'Privacy policy',
    'Grievance Redressal',
    'FSSAI Food Safety Connect app',
    'Dark Pattern Self Audit Certification',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: KidsCampColors.surfaceFooter,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  if (w >= 900) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(width: 160, child: _buildOnlineShoppingCol()),
                        const SizedBox(width: 24),
                        SizedBox(width: 170, child: _buildPoliciesCol()),
                        const SizedBox(width: 24),
                        Expanded(child: _buildAppAndSocialCol()),
                        const SizedBox(width: 24),
                        SizedBox(width: 250, child: _buildPromisesCol()),
                      ],
                    );
                  }
                  if (w >= 540) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(child: _buildOnlineShoppingCol()),
                            const SizedBox(width: 24),
                            Expanded(child: _buildPoliciesCol()),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(child: _buildAppAndSocialCol()),
                            const SizedBox(width: 24),
                            Expanded(child: _buildPromisesCol()),
                          ],
                        ),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      _buildOnlineShoppingCol(),
                      const SizedBox(height: 22),
                      _buildPoliciesCol(),
                      const SizedBox(height: 22),
                      _buildAppAndSocialCol(),
                      const SizedBox(height: 22),
                      _buildPromisesCol(),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              _buildPopularSearches(),
              const SizedBox(height: 28),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                children: <Widget>[
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: KidsCampColors.textFooter,
                      ),
                      children: <TextSpan>[
                        const TextSpan(text: 'In case of any concern, '),
                        TextSpan(
                          text: 'Contact Us',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: KidsCampColors.linkBlue,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => store.notify(
                                'KidsCamp Support: 080-40011450'),
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    '© 2026 www.kidscamp.com. All rights reserved.',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: KidsCampColors.textFooter,
                    ),
                  ),
                  const Text(
                    'A KidsCamp Lifestyle Company',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: KidsCampColors.textLight,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 20),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: KidsCampColors.border)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Registered Office Address',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: KidsCampColors.textPrimary,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 24,
                      runSpacing: 12,
                      alignment: WrapAlignment.spaceBetween,
                      children: <Widget>[
                        const Text(
                          'Buildings Alyssa,\n'
                          'Begonia and Clover situated in Embassy Tech Village,\n'
                          'Outer Ring Road,\n'
                          'Devarabeesanahalli Village,\n'
                          'Varthur Hobli,\n'
                          'Bengaluru – 560103, India',
                          style: TextStyle(
                            fontSize: 13.5,
                            height: 1.45,
                            color: KidsCampColors.textLight,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const <Widget>[
                            Text(
                              'CIN: U72300KA2007PTC041799',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: KidsCampColors.textLight,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text.rich(
                              TextSpan(
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: KidsCampColors.textLight,
                                ),
                                children: <TextSpan>[
                                  TextSpan(text: 'Telephone: '),
                                  TextSpan(
                                    text: '080-40011450',
                                    style: TextStyle(
                                      color: KidsCampColors.linkBlue,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildShoppingGuide(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _colTitle(String text, {VoidCallback? onTap}) {
    final child = Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: KidsCampColors.textPrimary,
      ),
    );
    return onTap != null ? InkWell(onTap: onTap, child: child) : child;
  }

  Widget _footerLink(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            color: KidsCampColors.textFooter,
          ),
        ),
      ),
    );
  }

  Widget _buildOnlineShoppingCol() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _colTitle(
          'ONLINE SHOPPING',
          onTap: () => store.navigate(const AppRoute.home()),
        ),
        const SizedBox(height: 10),
        ..._shopLinks.map(
          (lnk) => _footerLink(
            lnk.label,
            () => store.navigate(AppRoute.category(lnk.category)),
          ),
        ),
        const SizedBox(height: 20),
        _colTitle('USEFUL LINKS'),
        const SizedBox(height: 10),
        ..._usefulLinks.map(
          (label) => _footerLink(
            label,
            () => store.navigate(const AppRoute.category('women')),
          ),
        ),
      ],
    );
  }

  Widget _buildPoliciesCol() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _colTitle('CUSTOMER POLICIES'),
        const SizedBox(height: 10),
        ..._customerPolicies.map(
          (label) => _footerLink(
            label,
            () => store.navigate(const AppRoute.category('home')),
          ),
        ),
      ],
    );
  }

  Widget _buildAppAndSocialCol() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _colTitle('EXPERIENCE KIDSCAMP APP ON MOBILE'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const <Widget>[
            SizedBox(
              height: 42,
              width: 136,
              child: KcNetworkImage(
                url:
                    'https://constant.myntassets.com/web/assets/img/80cc455a-92d2-4b5c-a038-7da0d92af33f1539674178924-google_play.png',
                fit: BoxFit.contain,
                placeholderColor: Colors.transparent,
              ),
            ),
            SizedBox(
              height: 42,
              width: 130,
              child: KcNetworkImage(
                url:
                    'https://constant.myntassets.com/web/assets/img/bc5e11ad-0250-420a-ac71-115a57ca35d51539674178941-apple_store.png',
                fit: BoxFit.contain,
                placeholderColor: Colors.transparent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _colTitle('KEEP IN TOUCH'),
        const SizedBox(height: 12),
        Row(
          children: const <Widget>[
            SizedBox(
              width: 20,
              height: 20,
              child: KcNetworkImage(
                url:
                    'https://constant.myntassets.com/web/assets/img/d2bec182-bef5-4fab-ade0-034d21ec82e31574604275433-fb.png',
                fit: BoxFit.contain,
                placeholderColor: Colors.transparent,
              ),
            ),
            SizedBox(width: 14),
            SizedBox(
              width: 20,
              height: 20,
              child: KcNetworkImage(
                url:
                    'https://constant.myntassets.com/web/assets/img/f10bc513-c5a4-490c-9a9c-eb7a3cc8252b1574604275383-twitter.png',
                fit: BoxFit.contain,
                placeholderColor: Colors.transparent,
              ),
            ),
            SizedBox(width: 14),
            SizedBox(
              width: 28,
              height: 20,
              child: KcNetworkImage(
                url:
                    'https://constant.myntassets.com/web/assets/img/a7e3c86e-566a-44a6-a733-079389dd6a221574604275355-yt.png',
                fit: BoxFit.contain,
                placeholderColor: Colors.transparent,
              ),
            ),
            SizedBox(width: 14),
            SizedBox(
              width: 20,
              height: 22,
              child: KcNetworkImage(
                url:
                    'https://constant.myntassets.com/web/assets/img/b4fcca19-5fc1-4199-93ca-4cae3210ef7f1574604275408-insta.png',
                fit: BoxFit.contain,
                placeholderColor: Colors.transparent,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPromisesCol() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: const <Widget>[
            SizedBox(
              width: 48,
              height: 40,
              child: KcNetworkImage(
                url:
                    'https://constant.myntassets.com/web/assets/img/6c3306ca-1efa-4a27-8769-3b69d16948741574602902452-original.png',
                fit: BoxFit.contain,
                placeholderColor: Colors.transparent,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: 13.5,
                    color: KidsCampColors.textFooter,
                    height: 1.4,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: '100% ORIGINAL ',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: KidsCampColors.textPrimary,
                      ),
                    ),
                    TextSpan(
                        text: 'guarantee for all products at kidscamp.com'),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: const <Widget>[
            SizedBox(
              width: 48,
              height: 49,
              child: KcNetworkImage(
                url:
                    'https://assets.myntassets.com/assets/images/retaillabs/2023/5/22/becb1b16-86cc-4e78-bdc7-7801c17947831684737106127-Return-Window-image.png',
                fit: BoxFit.contain,
                placeholderColor: Colors.transparent,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: 13.5,
                    color: KidsCampColors.textFooter,
                    height: 1.4,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Return within 14days ',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: KidsCampColors.textPrimary,
                      ),
                    ),
                    TextSpan(text: 'of receiving your order'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPopularSearches() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            const Text(
              'POPULAR SEARCHES',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: KidsCampColors.textPrimary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(height: 1, color: KidsCampColors.border),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: popularSearchesList.asMap().entries.map((entry) {
            final idx = entry.key;
            final ps = entry.value;
            final isLast = idx == popularSearchesList.length - 1;
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                InkWell(
                  onTap: () => store.navigate(
                    AppRoute.category(ps.targetCategory),
                  ),
                  child: Text(
                    ps.label,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: KidsCampColors.textFooter,
                      height: 1.5,
                    ),
                  ),
                ),
                if (!isLast)
                  const Padding(
                    padding: EdgeInsets.only(left: 6),
                    child: Text(
                      '|',
                      style: TextStyle(
                        fontSize: 13,
                        color: KidsCampColors.borderInput,
                      ),
                    ),
                  ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildShoppingGuide() {
    var bulletIdx = 0;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 14),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: KidsCampColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: footerGuideBlocks.map((block) {
          if (block.type == GuideBlockType.bulletItem) {
            bulletIdx++;
          } else if (block.type == GuideBlockType.heading ||
              block.type == GuideBlockType.subheading) {
            bulletIdx = 0;
          }

          final isHeading = block.type == GuideBlockType.heading ||
              block.type == GuideBlockType.subheading;

          return Padding(
            padding: EdgeInsets.only(
              top: isHeading ? 16 : 6,
              bottom: 4,
              left: block.type == GuideBlockType.bulletItem ? 10 : 0,
            ),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: isHeading
                      ? KidsCampColors.textSecondary
                      : KidsCampColors.textLight,
                  fontWeight: isHeading ? FontWeight.w700 : FontWeight.w400,
                ),
                children: <InlineSpan>[
                  if (block.type == GuideBlockType.bulletItem)
                    TextSpan(
                      text: '$bulletIdx. ',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ...block.spans.map((sp) {
                    if (sp.isLink) {
                      return TextSpan(
                        text: sp.text,
                        style: const TextStyle(
                          color: KidsCampColors.textFooter,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => store.navigate(
                                const AppRoute.category('women'),
                              ),
                      );
                    }
                    return TextSpan(
                      text: sp.text,
                      style: sp.bold
                          ? const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: KidsCampColors.textSecondary,
                            )
                          : null,
                    );
                  }),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
