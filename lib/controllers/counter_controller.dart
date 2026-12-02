import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller GetX yang mengelola dua pendekatan state management:
/// 1. Reactive State Management (`countObs` dengan `.obs` & `Obx`)
/// 2. Simple State Management (`countBuilder` dengan `update()` & `GetBuilder`)
class CounterController extends GetxController {
  // 1. State Reactive untuk halaman Obx
  var countObs = 0.obs;

  // 2. State Biasa untuk halaman GetBuilder (wajib panggil update() saat berubah)
  int countBuilder = 0;

  // --- Method untuk pendekatan Reactive (Obx) ---

  /// Menambah nilai counter reactive dan memicu snackbar pada kelipatan 10.
  void incrementObs() {
    countObs.value++;
    _checkMilestone(countObs.value);
  }

  /// Mengurangi nilai counter reactive (dicegah agar tidak bernilai minus).
  void decrementObs() {
    if (countObs.value > 0) {
      countObs.value--;
    }
  }

  /// Mengembalikan nilai counter reactive ke 0.
  void resetObs() {
    countObs.value = 0;
  }

  // --- Method untuk pendekatan Simple State (GetBuilder) ---

  /// Menambah nilai counter GetBuilder, memanggil update(), dan cek kelipatan 10.
  void incrementBuilder() {
    countBuilder++;
    update();
    _checkMilestone(countBuilder);
  }

  /// Mengurangi nilai counter GetBuilder (dicegah agar tidak bernilai minus).
  void decrementBuilder() {
    if (countBuilder > 0) {
      countBuilder--;
      update();
    }
  }

  /// Mengembalikan nilai counter GetBuilder ke 0 dan memicu rebuild widget.
  void resetBuilder() {
    countBuilder = 0;
    update();
  }

  // --- Fitur GetX Tanpa BuildContext (Snackbar & Dialog) ---

  /// Menampilkan Get.snackbar setiap kali counter bertambah ke kelipatan 10
  /// (10, 20, 30, ... — angka 0 tidak memicu snackbar).
  void _checkMilestone(int nilai) {
    if (nilai > 0 && nilai % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter telah mencapai angka $nilai',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.indigo.shade700,
        colorText: Colors.white,
        icon: const Icon(
          Icons.celebration_rounded,
          color: Colors.amberAccent,
        ),
        margin: const EdgeInsets.all(16),
        borderRadius: 14,
        duration: const Duration(seconds: 2),
      );
    }
  }

  /// Menampilkan dialog konfirmasi reset tanpa BuildContext via Get.defaultDialog().
  void confirmReset({required bool isReactive}) {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      titleStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
      titlePadding: const EdgeInsets.only(top: 20, bottom: 8),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      radius: 16,
      cancel: OutlinedButton(
        onPressed: () => Get.back(),
        child: const Text('Batal'),
      ),
      confirm: FilledButton(
        onPressed: () {
          if (isReactive) {
            resetObs();
          } else {
            resetBuilder();
          }
          Get.back();
        },
        style: FilledButton.styleFrom(
          backgroundColor: Colors.red.shade600,
          foregroundColor: Colors.white,
        ),
        child: const Text('Ya, Reset'),
      ),
    );
  }
}
