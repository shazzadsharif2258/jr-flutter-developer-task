import 'package:get/get.dart';
import '../models/post.dart';
import '../services/api_service.dart';

class ArticleController extends GetxController {
  final posts = <Post>[].obs;
  final isLoading = false.obs;
  final isMore = true.obs;
  final _limit = 15;
  int _start = 0;

  @override
  void onInit() {
    super.onInit();
    fetchInitial();
  }

  Future<void> fetchInitial() async {
    posts.clear();
    isMore.value = true;
    _start = 0;
    await fetchMore();
  }

  Future<void> fetchMore() async {
    if (!isMore.value || isLoading.value) return;
    isLoading.value = true;
    try {
      final data = await Get.find<ApiService>().fetchPosts(_start, _limit);
      final chunk = data.map((e) => Post.fromJson(e)).toList();
      posts.addAll(chunk);
      _start += chunk.length;
      if (chunk.length < _limit) isMore.value = false;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
