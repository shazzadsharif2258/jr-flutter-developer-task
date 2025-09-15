import 'package:get/get.dart';
import '../views/auth/login_view.dart';
import '../views/home/article_list_view.dart';
import '../views/home/article_details_view.dart';
import '../views/settings/settings_view.dart';
import '../controllers/article_controller.dart';
import '../controllers/download_controller.dart';
import '../controllers/auth_controller.dart';
import '../bindings/initial_bindings.dart';
import '../routes/app_routes.dart';

class AppPages {
  static String get initial {
    final token = Get.find<AuthController>().token;
    return token == null ? Routes.login : Routes.list;
  }

  static final pages = <GetPage>[
    GetPage(
      name: Routes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.put(AuthController(), permanent: true);
      }),
    ),
    GetPage(
      name: Routes.list,
      page: () => const ArticleListView(),
      bindings: [
        InitialBindings(),
        BindingsBuilder(() {
          Get.put(ArticleController());
        }),
      ],
    ),
    GetPage(
      name: Routes.details,
      page: () => const ArticleDetailsView(),
      binding: BindingsBuilder(() {
        Get.put(DownloadController());
      }),
    ),
    GetPage(
      name: Routes.settings,
      page: () => const SettingsView(),
    ),
  ];
}
