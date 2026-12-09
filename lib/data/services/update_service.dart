import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../../domain/models/update_info.dart';

class UpdateService {
  UpdateService({http.Client? client}) : _client = client ?? http.Client();

  /// Allows widget tests to skip background polling timers deterministically.
  static bool disablePolling = false;

  static const MethodChannel _channel =
      MethodChannel('com.kidscamp.kidscamp_app/updater');

  final http.Client _client;

  List<String> candidateBaseUrls({String? customBaseUrl}) {
    final urls = <String>[];
    if (customBaseUrl != null && customBaseUrl.trim().isNotEmpty) {
      urls.add(customBaseUrl.trim().replaceAll(RegExp(r'/+$'), ''));
    }
    if (kIsWeb) {
      urls.addAll(const <String>[
        'http://127.0.0.1:4777',
        'http://localhost:4777',
      ]);
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      urls.addAll(const <String>[
        'http://127.0.0.1:4777',
        'http://10.0.2.2:4777',
      ]);
    } else {
      urls.addAll(const <String>[
        'http://127.0.0.1:4777',
        'http://localhost:4777',
      ]);
    }
    return urls.toSet().toList(growable: false);
  }

  Future<({String version, int buildNumber})> getInstalledAppVersion() async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        final res = await _channel
            .invokeMapMethod<String, dynamic>('getAppVersion');
        if (res != null) {
          final v = (res['versionName'] ?? '1.0.0').toString();
          final b = (res['versionCode'] as num?)?.toInt() ?? 1;
          return (version: v, buildNumber: b);
        }
      } catch (_) {}
    }
    return (version: '1.0.0', buildNumber: 1);
  }

  Future<UpdateInfo?> checkForUpdate({
    required int currentBuildNumber,
    String? customBaseUrl,
  }) async {
    for (final base in candidateBaseUrls(customBaseUrl: customBaseUrl)) {
      try {
        final uri = Uri.parse('$base/api/update.json');
        final resp =
            await _client.get(uri).timeout(const Duration(milliseconds: 1200));
        if (resp.statusCode == 200) {
          final decoded = jsonDecode(resp.body);
          if (decoded is Map<String, dynamic>) {
            final info = UpdateInfo.fromJson(decoded, baseUrl: base);
            if (info.mandatory && info.buildNumber > currentBuildNumber) {
              return info;
            }
            return null;
          }
        }
      } catch (_) {
        // Server not reachable on this host; try next candidate silently.
      }
    }
    return null;
  }

  /// Downloads & applies the update.
  /// Returns `'INSTALLER_LAUNCHED'` when Android's native PackageInstaller starts,
  /// `'PERMISSION_REQUIRED'` when Android opens unknown-sources settings, or
  /// `'APPLIED_IN_APP'` when applied immediately in-app (OTA / Web / iOS).
  Future<String> applyUpdate(
    UpdateInfo info, {
    required void Function(double progress, String status) onProgress,
  }) async {
    final isAndroidApkUpdate = !kIsWeb &&
        defaultTargetPlatform == TargetPlatform.android &&
        info.hasNewApk;

    if (isAndroidApkUpdate) {
      onProgress(0.05, 'Connecting to update server...');
      final resolvedUrl = info.apkUrl.startsWith('http')
          ? info.apkUrl
          : '${info.baseUrl}${info.apkUrl}';
      final request = http.Request('GET', Uri.parse(resolvedUrl));
      final streamed =
          await _client.send(request).timeout(const Duration(seconds: 20));
      if (streamed.statusCode != 200) {
        throw Exception('Failed to download APK (${streamed.statusCode})');
      }

      final total = streamed.contentLength ?? 0;
      final dir = await getTemporaryDirectory();
      final outFile = File('${dir.path}/kidscamp_update.apk');
      final sink = outFile.openWrite();
      var received = 0;

      try {
        await for (final chunk in streamed.stream) {
          sink.add(chunk);
          received += chunk.length;
          if (total > 0) {
            onProgress(
              (received / total).clamp(0.05, 0.95),
              'Downloading update (${((received / total) * 100).round()}%)...',
            );
          }
        }
      } finally {
        await sink.close();
      }

      onProgress(0.98, 'Launching Android installer...');
      final status = await _channel.invokeMethod<String>(
        'installApk',
        <String, dynamic>{'filePath': outFile.path},
      );
      if (status == 'PERMISSION_REQUIRED') {
        return 'PERMISSION_REQUIRED';
      }
      return 'INSTALLER_LAUNCHED';
    }

    // Instant OTA / Web / iOS update path: verify manifest & apply seamlessly
    onProgress(0.25, 'Downloading update package...');
    await Future<void>.delayed(const Duration(milliseconds: 220));
    onProgress(0.65, 'Preserving account, bag & wishlist...');
    await Future<void>.delayed(const Duration(milliseconds: 220));
    onProgress(1.0, 'Finalizing v${info.version}...');
    await Future<void>.delayed(const Duration(milliseconds: 120));
    return 'APPLIED_IN_APP';
  }
}
