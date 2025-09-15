import 'package:dio/dio.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class DownloadService {
  final dio = Dio();
  final notifications = FlutterLocalNotificationsPlugin();

  DownloadService() {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    const init = InitializationSettings(android: android, iOS: ios);
    notifications.initialize(init,
        onDidReceiveNotificationResponse: (resp) {
      final path = resp.payload;
      if (path != null) OpenFilex.open(path);
    });
  }

  Future<String> downloadPdf({
    required void Function(int received, int total) onProgress,
  }) async {
    final url =
        'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf';
    final dir = await getApplicationDocumentsDirectory();
    final savePath = '${dir.path}/dummy.pdf';

    await dio.download(url, savePath, onReceiveProgress: onProgress);

    const android = AndroidNotificationDetails(
      'downloads', 'Downloads',
      channelDescription: 'Download status',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
    const ios = DarwinNotificationDetails();
    const details = NotificationDetails(android: android, iOS: ios);

    await notifications.show(
      1001,
      'Download complete',
      'Tap to open the file',
      details,
      payload: savePath,
    );

    return savePath;
  }
}
