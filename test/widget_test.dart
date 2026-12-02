import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kontak_kita/main.dart';
import 'package:kontak_kita/models/contact_model.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  test('generateDummyContacts produces at least 15 valid contacts', () {
    final contacts = Contact.generateDummyContacts(count: 18);
    expect(contacts.length, greaterThanOrEqualTo(15));
    for (final contact in contacts) {
      expect(contact.name, isNotEmpty);
      expect(contact.phone, isNotEmpty);
      expect(contact.email, contains('@'));
      expect(Contact.categories, contains(contact.category));
    }
  });

  testWidgets('KontakKita navigates between Kontak, Cari, and Profil tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const KontakKitaApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('KontakKita'), findsOneWidget);
    expect(find.text('Daftar Kontak'), findsOneWidget);
    expect(find.textContaining('Ditambahkan pada:'), findsWidgets);

    // Tap tab Cari
    await tester.tap(find.text('Cari'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Cari Kontak'), findsOneWidget);
    expect(find.text('Kategori Kontak'), findsOneWidget);

    // Buka DropdownSearch dan pilih kategori Keluarga
    await tester.tap(find.byType(DropdownSearch<String>));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Keluarga').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.textContaining('(Keluarga)'), findsOneWidget);

    // Tap tab Profil
    await tester.tap(find.text('Profil'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Profil Saya'), findsOneWidget);
    expect(find.text('Sistem Informasi'), findsOneWidget);
    expect(find.text('Mobile Programming'), findsOneWidget);
  });
}
