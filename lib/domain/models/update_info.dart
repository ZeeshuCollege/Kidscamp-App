class UpdateInfo {
  const UpdateInfo({
    required this.version,
    required this.buildNumber,
    required this.mandatory,
    required this.hasNewApk,
    required this.releaseNotes,
    required this.apkUrl,
    required this.baseUrl,
  });

  final String version;
  final int buildNumber;
  final bool mandatory;
  final bool hasNewApk;
  final String releaseNotes;
  final String apkUrl;
  final String baseUrl;

  factory UpdateInfo.fromJson(Map<String, dynamic> json, {required String baseUrl}) {
    return UpdateInfo(
      version: (json['version'] ?? '1.0.0').toString(),
      buildNumber: (json['buildNumber'] as num?)?.toInt() ?? 1,
      mandatory: json['mandatory'] == true,
      hasNewApk: json['hasNewApk'] == true,
      releaseNotes: (json['releaseNotes'] ??
              'KidsCamp mandatory update is ready. Your account and data will be preserved.')
          .toString(),
      apkUrl: (json['apkUrl'] ?? '/kidscamp.apk').toString(),
      baseUrl: baseUrl,
    );
  }
}
