import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../utils/translations.dart';
import '../../utils/theme.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = GetStorage();
    final isDark = (storage.read<bool>('dark') ?? false).obs;
    final lang = (storage.read<String>('locale') ?? 'en').obs;

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      body: ListView(
        children: [
          ListTile(
            title: Text('language'.tr),
            subtitle: Text(lang.value == 'en' ? 'english'.tr : 'bangla'.tr),
            trailing: DropdownButton<String>(
              value: lang.value,
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'bn', child: Text('বাংলা')),
              ],
              onChanged: (v) {
                if (v == null) return;
                lang.value = v;
                LocaleHelper.changeTo(v);
              },
            ),
          ),
          Obx(() => SwitchListTile(
                title: Text('dark_mode'.tr),
                value: isDark.value,
                onChanged: (v) {
                  isDark.value = v;
                  ThemeHelper.toggleDark(v);
                  Get.changeThemeMode(v ? ThemeMode.dark : ThemeMode.light);
                },
              )),
        ],
      ),
    );
  }
}
