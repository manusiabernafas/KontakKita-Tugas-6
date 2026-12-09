/// Model data sederhana untuk merepresentasikan item katalog modul belajar / produk digital.
class ItemModel {
  final String id;
  final String nama;
  final String deskripsi;
  final String kategori;
  final int harga;

  const ItemModel({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.kategori,
    required this.harga,
  });

  /// Format harga dalam mata uang Rupiah (contoh: Rp 75.000).
  String get hargaFormatted {
    if (harga == 0) return 'Gratis';
    final digits = harga.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      final positionFromEnd = digits.length - i;
      if (i > 0 && positionFromEnd % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(digits[i]);
    }
    return 'Rp $buffer';
  }
}
