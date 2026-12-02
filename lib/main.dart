import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'models/contact_model.dart';
import 'pages/contact_page.dart';
import 'pages/profile_page.dart';
import 'pages/search_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  runApp(const KontakKitaApp());
}

/// Root widget aplikasi KontakKita.
class KontakKitaApp extends StatelessWidget {
  const KontakKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KontakKita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const MainNavigationPage(),
    );
  }
}

/// Halaman induk yang mengelola navigasi tiga tab menggunakan ConvexAppBar.
class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 0;
  late final List<Contact> _contacts;

  static const List<String> _pageTitles = [
    'KontakKita',
    'Cari Kontak',
    'Profil Saya',
  ];

  @override
  void initState() {
    super.initState();
    _contacts = Contact.generateDummyContacts(count: 18);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        title: Text(
          _pageTitles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          ContactPage(contacts: _contacts),
          SearchPage(contacts: _contacts),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: ConvexAppBar(
        style: TabStyle.reactCircle,
        backgroundColor: colorScheme.primary,
        activeColor: colorScheme.onPrimary,
        color: colorScheme.onPrimary.withValues(alpha: 0.75),
        initialActiveIndex: _selectedIndex,
        items: const [
          TabItem(icon: Icons.contacts, title: 'Kontak'),
          TabItem(icon: Icons.search, title: 'Cari'),
          TabItem(icon: Icons.person, title: 'Profil'),
        ],
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
