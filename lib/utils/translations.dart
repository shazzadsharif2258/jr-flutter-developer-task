import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';


class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': {
          'login': 'Login',
          'email': 'Email',
          'password': 'Password',
          'sign_in': 'Sign in',
          'logout': 'Logout',
          'articles': 'Articles',
          'pull_to_refresh': 'Pull to refresh',
          'details': 'Details',
          'download_file': 'Download File',
          'settings': 'Settings',
          'language': 'Language',
          'theme': 'Theme',
          'dark_mode': 'Dark mode',
          'english': 'English',
          'bangla': 'Bangla',
        },
        'bn': {
          'login': 'লগইন',
          'email': 'ইমেইল',
          'password': 'পাসওয়ার্ড',
          'sign_in': 'সাইন ইন',
          'logout': 'লগআউট',
          'articles': 'আর্টিকেল',
          'pull_to_refresh': 'রিফ্রেশ করতে টানুন',
          'details': 'বিস্তারিত',
          'download_file': 'ফাইল ডাউনলোড',
          'settings': 'সেটিংস',
          'language': 'ভাষা',
          'theme': 'থিম',
          'dark_mode': 'ডার্ক মোড',
          'english': 'ইংরেজি',
          'bangla': 'বাংলা',
        },
      };
}

class LocaleHelper {
  static void changeTo(String code) {
    final storage = GetStorage();
    storage.write('locale', code);
    Get.updateLocale(Locale(code));
  }
}
