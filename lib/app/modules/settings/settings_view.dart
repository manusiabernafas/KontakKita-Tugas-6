import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'settings_controller.dart';

/// Halaman Pengaturan untuk mengatur Mode Gelap dan notifikasi secara persisten via GetStorage.
class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pengaturan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Kartu ringkasan preferensi tersimpan
            Obx(
              () => Card(
                elevation: 0,
                color: colorScheme.secondaryContainer.withValues(alpha: 0.65),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Icon(
                        controller.isDarkMode.value
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                        size: 32,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Preferensi Tersimpan (GetStorage)',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Tema: ${controller.isDarkMode.value ? 'Gelap' : 'Terang'} • '
                              'Notifikasi: ${controller.isNotificationsEnabled.value ? 'Aktif' : 'Nonaktif'}',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Switch Mode Gelap
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Obx(
                    () => SwitchListTile(
                      secondary: const Icon(Icons.brightness_6_rounded),
                      title: const Text(
                        'Mode Gelap',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Ubah tampilan tema aplikasi antara Light dan Dark Mode',
                      ),
                      value: controller.isDarkMode.value,
                      onChanged: controller.toggleDarkMode,
                    ),
                  ),
                  const Divider(height: 1),
                  // Switch preferensi tambahan: Notifikasi Belajar
                  Obx(
                    () => SwitchListTile(
                      secondary: const Icon(Icons.notifications_active_rounded),
                      title: const Text(
                        'Notifikasi Pengingat Belajar',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Aktifkan pengingat harian untuk melanjutkan modul',
                      ),
                      value: controller.isNotificationsEnabled.value,
                      onChanged: controller.toggleNotifications,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
