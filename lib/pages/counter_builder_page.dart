import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

/// Versi 2: Halaman Counter menggunakan Simple State Management (`GetBuilder`).
/// Menggunakan StatelessWidget tanpa StatefulWidget maupun setState().
class CounterBuilderPage extends StatelessWidget {
  const CounterBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil instance CounterController yang sudah didaftarkan via Get.put()
    final CounterController controller = Get.find<CounterController>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Counter GetX — GetBuilder',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: colorScheme.tertiaryContainer,
        foregroundColor: colorScheme.onTertiaryContainer,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Kartu informasi pendekatan Simple State Management
              Card(
                elevation: 0,
                color: colorScheme.tertiaryContainer.withValues(alpha: 0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.memory_rounded,
                        color: colorScheme.tertiary,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Simple State (GetBuilder)',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'UI hanya di-rebuild saat method update() dipanggil di controller.',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Kartu penampil angka counter
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 40,
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Nilai Counter (GetBuilder)',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 12),
                      // PERBANDINGAN Obx vs GetBuilder:
                      // - Obx menggunakan reactive stream/worker (.obs) sehingga
                      //   otomatis me-rebuild widget setiap kali nilai variabel
                      //   reaktif di dalamnya berubah, namun membutuhkan listener stream.
                      // - GetBuilder menggunakan manual trigger via pemanggilan
                      //   update() di dalam controller (tidak membuat stream listener),
                      //   sehingga lebih hemat memori dan CPU serta sangat cocok
                      //   untuk pembaruan state secara massal atau terkontrol.
                      GetBuilder<CounterController>(
                        builder: (ctrl) => Text(
                          '${ctrl.countBuilder}',
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.tertiary,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Baris tombol Kurang (-), Reset, dan Tambah (+)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: controller.decrementBuilder,
                      icon: const Icon(Icons.remove_rounded),
                      label: const Text('Kurang'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () =>
                          controller.confirmReset(isReactive: false),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Reset'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: controller.incrementBuilder,
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Tambah'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Tombol kembali ke halaman Obx tanpa BuildContext
              OutlinedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Kembali ke Halaman Obx'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
