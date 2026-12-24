import 'dart:convert';
import 'dart:io';

import 'update_checker.dart';

const _latestReleaseApi =
    'https://api.github.com/repos/ridhanmaulidi0/project-uas/releases/latest';

Future<UpdateInfo?> checkForUpdate({required String currentVersion}) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
  try {
    final request = await client.getUrl(Uri.parse(_latestReleaseApi));
    request.headers.set(HttpHeaders.acceptHeader, 'application/vnd.github+json');
    request.headers.set(HttpHeaders.userAgentHeader, 'BagiKelompok-App');

    final response = await request.close().timeout(const Duration(seconds: 5));
    if (response.statusCode != 200) return null;

    final body = await response.transform(utf8.decoder).join();
    final data = jsonDecode(body) as Map<String, dynamic>;
    final tagName = data['tag_name'] as String?;
    final htmlUrl = data['html_url'] as String?;
    if (tagName == null || htmlUrl == null) return null;
    if (!isNewerVersion(tagName, currentVersion)) return null;

    final assets = (data['assets'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .toList();

    String? assetUrl(String suffix) {
      for (final asset in assets) {
        final name = asset['name'] as String? ?? '';
        final url = asset['browser_download_url'] as String?;
        if (name.endsWith(suffix) && url != null) return url;
      }
      return null;
    }

    String downloadUrl = htmlUrl;
    if (Platform.isAndroid) {
      downloadUrl = assetUrl('.apk') ?? htmlUrl;
    } else if (Platform.isWindows) {
      downloadUrl = assetUrl('-windows.zip') ?? htmlUrl;
    }

    return UpdateInfo(latestVersion: tagName, downloadUrl: downloadUrl);
  } catch (_) {
    return null;
  } finally {
    client.close(force: true);
  }
}
