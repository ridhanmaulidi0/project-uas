import 'update_checker_stub.dart'
    if (dart.library.io) 'update_checker_io.dart' as impl;

const String currentAppVersion = String.fromEnvironment(
  'APP_VERSION',
  defaultValue: '1.0.0',
);

class UpdateInfo {
  const UpdateInfo({
    required this.latestVersion,
    required this.downloadUrl,
  });

  final String latestVersion;
  final String downloadUrl;
}

bool isNewerVersion(String latest, String current) {
  List<int> parse(String v) {
    final cleaned = v.trim().replaceFirst(RegExp(r'^v'), '').split('+').first;
    final parts = cleaned.split('.');
    return List.generate(
      3,
      (i) => i < parts.length ? int.tryParse(parts[i]) ?? 0 : 0,
    );
  }

  final a = parse(latest);
  final b = parse(current);
  for (var i = 0; i < 3; i++) {
    if (a[i] != b[i]) return a[i] > b[i];
  }
  return false;
}

Future<UpdateInfo?> checkForUpdate({
  String currentVersion = currentAppVersion,
}) {
  return impl.checkForUpdate(currentVersion: currentVersion);
}
