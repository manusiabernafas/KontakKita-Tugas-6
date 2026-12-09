import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:kontak_kita/app/modules/detail_item/detail_item_view.dart';
import 'package:kontak_kita/app/modules/list_item/list_item_view.dart';
import 'package:kontak_kita/app/modules/settings/settings_controller.dart';
import 'package:kontak_kita/app/modules/settings/settings_view.dart';
import 'package:kontak_kita/app/routes/app_routes.dart';
import 'package:kontak_kita/main.dart';

void main() {
  late Directory tempDir;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    tempDir = Directory.systemTemp.createTempSync('get_storage_test_');

    const pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProviderChannel, (MethodCall call) async {
      return tempDir.path;
    });

    await GetStorage.init();
  });

  setUp(() async {
    await GetStorage().erase();
    Get.reset();
  });

  tearDownAll(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  testWidgets(
      'Navigasi Home -> ListItem (via ListItemBinding) -> DetailItem (via Get.arguments)',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Beranda tampil
    expect(find.text('Beranda GetX'), findsOneWidget);
    expect(find.text('Lihat Daftar Modul & Produk'), findsOneWidget);

    // Navigasi ke ListItemView (/list-item)
    await tester.tap(find.text('Lihat Daftar Modul & Produk'));
    await tester.pumpAndSettle();

    expect(find.byType(ListItemView), findsOneWidget);
    expect(find.text('Katalog Modul Belajar'), findsOneWidget);
    expect(find.text('Mastering Flutter & Dart Dasar'), findsOneWidget);
    expect(find.text('GetX State, Route & Dependency'), findsOneWidget);

    // Tap item kedua untuk navigasi ke DetailItemView dengan arguments
    await tester.tap(find.text('GetX State, Route & Dependency'));
    await tester.pumpAndSettle();

    expect(find.byType(DetailItemView), findsOneWidget);
    expect(find.text('Detail Modul'), findsOneWidget);
    expect(find.text('MOD-02'), findsOneWidget);
    expect(find.text('Rp 75.000'), findsOneWidget);
    expect(find.text('State Management'), findsOneWidget);
  });

  testWidgets('DetailItemView menangani Get.arguments null dengan aman',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    Get.toNamed(Routes.DETAIL_ITEM);
    await tester.pumpAndSettle();

    expect(find.byType(DetailItemView), findsOneWidget);
    expect(find.text('Data modul tidak ditemukan'), findsOneWidget);
  });

  testWidgets(
      'Pengaturan Mode Gelap dan Notifikasi tersimpan di GetStorage dan tetap bertahan setelah restart',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Buka halaman Pengaturan
    await tester.tap(find.text('Pengaturan Aplikasi'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsView), findsOneWidget);

    // Kondisi awal: Mode Gelap false, Notifikasi true
    expect(GetStorage().read<bool>(SettingsController.darkModeKey), isNull);

    // Aktifkan Mode Gelap dan matikan Notifikasi
    await tester.tap(find.text('Mode Gelap'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Notifikasi Pengingat Belajar'));
    await tester.pumpAndSettle();

    expect(GetStorage().read<bool>(SettingsController.darkModeKey), isTrue);
    expect(
      GetStorage().read<bool>(SettingsController.notificationKey),
      isFalse,
    );
    expect(Get.isDarkMode, isTrue);

    // Simulasikan restart penuh aplikasi (reset GetX & mount ulang MyApp)
    Get.reset();
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final GetMaterialApp appAfterRestart =
        tester.widget<GetMaterialApp>(find.byType(GetMaterialApp));
    expect(appAfterRestart.themeMode, ThemeMode.dark);

    // Buka Pengaturan lagi dan pastikan switch memuat nilai tersimpan
    await tester.tap(find.text('Pengaturan Aplikasi'));
    await tester.pumpAndSettle();
    expect(find.text('Tema: Gelap • Notifikasi: Nonaktif'), findsOneWidget);
  });
}
