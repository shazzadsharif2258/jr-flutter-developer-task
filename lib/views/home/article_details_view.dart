import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/post.dart';
import '../../controllers/download_controller.dart';

class ArticleDetailsView extends GetView<DownloadController> {
  const ArticleDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final post = Get.arguments as Post;

    return Scaffold(
      appBar: AppBar(title: Text('details'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(post.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Expanded(child: SingleChildScrollView(child: Text(post.body))),
            const SizedBox(height: 12),
            Obx(() {
              final downloading = controller.isDownloading.value;
              final pct = (controller.progress.value * 100).toStringAsFixed(0);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (downloading)
                    LinearProgressIndicator(value: controller.progress.value),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    icon: const Icon(Icons.download),
                    onPressed: downloading ? null : controller.startDownload,
                    label: Text(downloading
                        ? '${'download_file'.tr}  $pct%'
                        : 'download_file'.tr),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
