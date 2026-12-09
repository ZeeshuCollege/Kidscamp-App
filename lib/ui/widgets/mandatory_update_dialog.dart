import 'package:flutter/material.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import 'kidscamp_logo.dart';

Future<void> showMandatoryUpdateDialog(
  BuildContext context, {
  required KidsCampStore store,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.65),
    builder: (ctx) => _MandatoryUpdateDialog(store: store),
  );
}

Future<void> showUpdateServerConfigDialog(
  BuildContext context, {
  required KidsCampStore store,
}) {
  final ctrl = TextEditingController(text: store.updateServerUrl);
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      title: const Text(
        'KidsCamp Update Server',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: KidsCampColors.textPrimary,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Current version: v${store.currentVersion}+${store.currentBuildNumber}',
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: KidsCampColors.pink,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Optional LAN URL for Wi-Fi physical phones (e.g. http://192.168.0.101:4777). Leave blank for USB/Emulator/Chrome.',
            style: TextStyle(
              fontSize: 12,
              color: KidsCampColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: ctrl,
            decoration: const InputDecoration(
              hintText: 'http://192.168.0.101:4777',
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('CANCEL'),
        ),
        ElevatedButton(
          onPressed: () async {
            Navigator.of(ctx).pop();
            await store.setUpdateServerUrl(ctrl.text);
            store.notify('Checked for updates');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: KidsCampColors.pinkCta,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          child: const Text('SAVE & CHECK'),
        ),
      ],
    ),
  );
}

class _MandatoryUpdateDialog extends StatelessWidget {
  const _MandatoryUpdateDialog({required this.store});

  final KidsCampStore store;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final info = store.pendingMandatoryUpdate;
          if (info == null) {
            return const SizedBox.shrink();
          }

          return Dialog(
            backgroundColor: KidsCampColors.surfaceWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 24,
            ),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            const KidsCampWordmark(
                              fontSize: 16,
                              logoWidth: 26,
                              logoHeight: 24,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: KidsCampColors.pink,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: const Text(
                                'MANDATORY',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Update Required',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: KidsCampColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'v${store.currentVersion}+${store.currentBuildNumber}  →  v${info.version}+${info.buildNumber}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: KidsCampColors.pink,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Text(
                          info.releaseNotes,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.45,
                            color: KidsCampColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2FBF8),
                            border: Border.all(
                              color: KidsCampColors.successGreen
                                  .withValues(alpha: 0.35),
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: const <Widget>[
                              Icon(
                                Icons.verified_user_outlined,
                                size: 18,
                                color: KidsCampColors.successGreen,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'You will stay logged in and your bag & wishlist data will be kept.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: KidsCampColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (store.isUpdating ||
                            store.updateStatusText.isNotEmpty) ...<Widget>[
                          const SizedBox(height: 16),
                          LinearProgressIndicator(
                            value: store.updateProgress > 0
                                ? store.updateProgress
                                : null,
                            minHeight: 6,
                            backgroundColor: KidsCampColors.surfaceInput,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              KidsCampColors.pink,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            store.updateStatusText,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: KidsCampColors.textSecondary,
                            ),
                          ),
                        ],
                        if (store.updateError != null) ...<Widget>[
                          const SizedBox(height: 12),
                          Text(
                            store.updateError!,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: KidsCampColors.pink,
                            ),
                          ),
                        ],
                        const SizedBox(height: 18),
                        ElevatedButton(
                          onPressed: store.isUpdating
                              ? null
                              : store.applyMandatoryUpdate,
                          style: KidsCampButtons.pink(),
                          child: Text(
                            store.isUpdating
                                ? 'UPDATING...'
                                : (store.updateError != null
                                    ? 'RETRY UPDATE'
                                    : 'UPDATE NOW'),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
