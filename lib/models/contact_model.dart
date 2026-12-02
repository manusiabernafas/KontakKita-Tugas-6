import 'package:faker/faker.dart';

/// Model data untuk merepresentasikan satu entri kontak pada aplikasi KontakKita.
class Contact {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String category;
  final DateTime addedAt;

  const Contact({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.category,
    required this.addedAt,
  });

  /// Daftar kategori kontak yang tersedia.
  static const List<String> categories = [
    'Keluarga',
    'Teman',
    'Kerja',
  ];

  /// Menghasilkan daftar kontak dummy menggunakan package `faker`.
  static List<Contact> generateDummyContacts({int count = 18}) {
    final faker = Faker();
    final startDate = DateTime(2025, 1, 1);
    final endDate = DateTime(2026, 12, 1);

    const phonePatterns = [
      '0812-####-####',
      '0813-####-####',
      '0821-####-####',
      '0852-####-####',
      '0878-####-####',
    ];

    return List<Contact>.generate(count, (index) {
      final firstName = faker.person.firstName();
      final lastName = faker.person.lastName();
      final fullName = '$firstName $lastName';
      final cleanUser =
          '${firstName.toLowerCase()}.${lastName.toLowerCase()}'
              .replaceAll(RegExp(r'[^a-z0-9.]'), '');

      return Contact(
        id: 'contact_${index + 1}',
        name: fullName,
        phone: faker.phoneNumber.random.fromPattern(phonePatterns),
        email: '$cleanUser@${faker.internet.domainName()}',
        category: faker.randomGenerator.element(categories),
        addedAt: faker.date.dateTimeBetween(startDate, endDate),
      );
    });
  }
}
