import 'package:get/get.dart';
import '../services/download_service.dart';

class DownloadController extends GetxController {
  final progress = 0.0.obs;
  final isDownloading = false.obs;
  String? localPath;

  Future<void> startDownload() async {
    if (isDownloading.value) return;
    isDownloading.value = true;
    try {
      localPath = await Get.find<DownloadService>().downloadPdf(
        onProgress: (r, t) {
          if (t > 0) progress.value = r / t;
        },
      );
      Get.snackbar('Done', 'Saved to: $localPath');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isDownloading.value = false;
    }
  }
}
