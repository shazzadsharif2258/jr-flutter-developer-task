import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'bindings/initial_bindings.dart';
import 'routes/app_pages.dart';
import 'utils/translations.dart';
import 'utils/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // local storage
  InitialBindings().dependencies(); // register singletons
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = GetStorage();
    final savedLocaleCode = storage.read<String>('locale') ?? 'en';
    final isDark = storage.read<bool>('dark') ?? false;

    return GetMaterialApp(
      title: 'Assesment Apps',
      translations: AppTranslations(),
      locale: Locale(savedLocaleCode),
      fallbackLocale: const Locale('en'),
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      initialRoute: AppPages.initial, // decides by token
      getPages: AppPages.pages,
      debugShowCheckedModeBanner: false,
    );
  }
}
