import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Controller Pengaturan yang menyimpan preferensi tema dan notifikasi ke GetStorage.
class SettingsController extends GetxController {
  static const String darkModeKey = 'isDarkMode';
  static const String notificationKey = 'isNotificationsEnabled';

  final GetStorage _storage = GetStorage();

  /// Status Mode Gelap (Dark Mode).
  final isDarkMode = false.obs;

  /// Preferensi tambahan: status notifikasi pengingat belajar.
  final isNotificationsEnabled = true.obs;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _storage.read<bool>(darkModeKey) ?? false;
    isNotificationsEnabled.value =
        _storage.read<bool>(notificationKey) ?? true;
  }

  /// Mengubah Mode Gelap secara real-time dan menyimpannya ke GetStorage.
  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    _storage.write(darkModeKey, value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  /// Mengubah preferensi notifikasi dan menyimpannya ke GetStorage.
  void toggleNotifications(bool value) {
    isNotificationsEnabled.value = value;
    _storage.write(notificationKey, value);
  }
}
