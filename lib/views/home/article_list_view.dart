import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/article_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class ArticleListView extends GetView<ArticleController> {
  const ArticleListView({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollCtl = ScrollController();

    scrollCtl.addListener(() {
      if (scrollCtl.position.pixels >=
          scrollCtl.position.maxScrollExtent - 200) {
        controller.fetchMore();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('articles'.tr),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Get.toNamed(Routes.settings),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Get.find<AuthController>().logout(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => controller.fetchInitial(),
        child: Obx(() {
          final items = controller.posts;
          return ListView.separated(
            controller: scrollCtl,
            padding: const EdgeInsets.all(12),
            itemCount: items.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (ctx, i) {
              if (i == items.length) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: controller.isMore.value
                        ? const CircularProgressIndicator()
                        : const Text('— end —'),
                  ),
                );
              }
              final p = items[i];
              return ListTile(
                tileColor: Theme.of(ctx).colorScheme.surfaceContainerHighest,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                title: Text(p.title),
                subtitle: Text(
                  p.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => Get.toNamed(Routes.details, arguments: p),
              );
            },
          );
        }),
      ),
    );
  }
}
