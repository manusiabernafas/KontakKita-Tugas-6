import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:kontak_kita/controllers/counter_controller.dart';
import 'package:kontak_kita/main.dart';
import 'package:kontak_kita/pages/counter_builder_page.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  test('CounterController manages Obx and GetBuilder states independently', () {
    final controller = CounterController();

    expect(controller.countObs.value, 0);
    expect(controller.countBuilder, 0);

    controller.incrementObs();
    expect(controller.countObs.value, 1);
    expect(controller.countBuilder, 0);

    controller.decrementObs();
    expect(controller.countObs.value, 0);
    // Tidak turun di bawah 0
    controller.decrementObs();
    expect(controller.countObs.value, 0);

    controller.incrementBuilder();
    controller.incrementBuilder();
    expect(controller.countBuilder, 2);

    controller.resetBuilder();
    expect(controller.countBuilder, 0);
  });

  testWidgets(
      'Obx page updates reactively, shows milestone snackbar & reset dialog, and navigates to GetBuilder page',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Halaman awal adalah CounterObxPage dengan angka 0
    expect(find.text('Counter GetX — Obx'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    // Tambah dan Kurang pada halaman Obx
    await tester.tap(find.text('Tambah'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Kurang'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    // Pastikan tidak memicu snackbar pada 0, lalu tekan Tambah hingga 10
    for (int i = 0; i < 10; i++) {
      await tester.tap(find.text('Tambah'));
      await tester.pump();
    }
    expect(find.text('10'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Selamat!'), findsOneWidget);
    expect(find.text('Counter telah mencapai angka 10'), findsOneWidget);

    // Tunggu snackbar selesai agar overlay bersih sebelum dialog
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Uji dialog konfirmasi reset: Batal dulu, lalu Ya, Reset
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(find.text('Konfirmasi Reset'), findsOneWidget);
    expect(find.text('Yakin reset?'), findsOneWidget);

    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(find.text('10'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ya, Reset'));
    await tester.pumpAndSettle();
    expect(find.text('0'), findsOneWidget);

    // Navigasi ke halaman GetBuilder
    await tester.tap(find.text('Pindah ke Halaman GetBuilder'));
    await tester.pumpAndSettle();
    expect(find.byType(CounterBuilderPage), findsOneWidget);
    expect(find.text('Counter GetX — GetBuilder'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    // Tambah di halaman GetBuilder hingga 10 dan cek snackbar
    for (int i = 0; i < 10; i++) {
      await tester.tap(find.text('Tambah'));
      await tester.pump();
    }
    expect(find.text('10'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Selamat!'), findsOneWidget);
    expect(find.text('Counter telah mencapai angka 10'), findsOneWidget);

    // Tunggu snackbar selesai sebelum test berakhir
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
