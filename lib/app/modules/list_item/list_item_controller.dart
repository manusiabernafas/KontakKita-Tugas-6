import 'package:get/get.dart';

import '../../models/item_model.dart';

/// Controller untuk mengelola data katalog modul belajar pada halaman List Item.
class ListItemController extends GetxController {
  /// Daftar modul belajar / produk digital yang ditampilkan di ListItemView.
  final items = <ItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadDummyItems();
  }

  void _loadDummyItems() {
    items.assignAll(const [
      ItemModel(
        id: 'MOD-01',
        nama: 'Mastering Flutter & Dart Dasar',
        deskripsi:
            'Panduan lengkap membangun antarmuka modern dengan Material 3, widget tree, layout responsif, dan manajemen aset.',
        kategori: 'Mobile Dev',
        harga: 0,
      ),
      ItemModel(
        id: 'MOD-02',
        nama: 'GetX State, Route & Dependency',
        deskripsi:
            'Kupas tuntas Obx, GetBuilder, Named Routes, Bindings, serta dependency injection yang bersih dan terstruktur.',
        kategori: 'State Management',
        harga: 75000,
      ),
      ItemModel(
        id: 'MOD-03',
        nama: 'Penyimpanan Lokal dengan GetStorage',
        deskripsi:
            'Implementasi penyimpanan key-value super cepat untuk menyimpan preferensi pengguna seperti tema gelap dan pengaturan.',
        kategori: 'Local Storage',
        harga: 50000,
      ),
      ItemModel(
        id: 'MOD-04',
        nama: 'Clean Architecture di Flutter',
        deskripsi:
            'Memisahkan layer presentasi, domain, dan data agar aplikasi mudah dirawat, diuji, dan dikembangkan secara tim.',
        kategori: 'Arsitektur',
        harga: 120000,
      ),
      ItemModel(
        id: 'MOD-05',
        nama: 'REST API & Error Handling Modern',
        deskripsi:
            'Integrasi API dengan Dio/GetConnect, parsing model JSON type-safe, serta penanganan state loading dan error.',
        kategori: 'Backend & API',
        harga: 95000,
      ),
      ItemModel(
        id: 'MOD-06',
        nama: 'Widget Testing & Automated QA',
        deskripsi:
            'Menulis unit test dan widget test yang andal di Flutter untuk memastikan fitur navigasi dan logika bisnis bebas regresi.',
        kategori: 'Testing',
        harga: 65000,
      ),
    ]);
  }
}
