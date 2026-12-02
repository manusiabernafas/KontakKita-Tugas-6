import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';

/// Halaman profil pengguna yang menampilkan foto profil beranimasi dan biodata mahasiswa.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
      child: Column(
        children: [
          AvatarGlow(
            glowColor: colorScheme.primary,
            glowCount: 2,
            glowRadiusFactor: 0.45,
            duration: const Duration(milliseconds: 2000),
            repeat: true,
            child: Material(
              elevation: 4,
              shape: const CircleBorder(),
              child: CircleAvatar(
                radius: 56,
                backgroundColor: colorScheme.primaryContainer,
                child: Icon(
                  Icons.person_rounded,
                  size: 60,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Profil Mahasiswa',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'Aplikasi KontakKita',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: const [
                  _BiodataTile(
                    icon: Icons.badge_outlined,
                    label: 'Nama',
                    value: 'Muhammad Rizky Pratama',
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16),
                  _BiodataTile(
                    icon: Icons.numbers_rounded,
                    label: 'NIM',
                    value: '2301010042',
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16),
                  _BiodataTile(
                    icon: Icons.school_outlined,
                    label: 'Program Studi',
                    value: 'Sistem Informasi',
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16),
                  _BiodataTile(
                    icon: Icons.menu_book_outlined,
                    label: 'Mata Kuliah',
                    value: 'Mobile Programming',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BiodataTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _BiodataTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: colorScheme.secondaryContainer,
        child: Icon(
          icon,
          size: 20,
          color: colorScheme.onSecondaryContainer,
        ),
      ),
      title: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
      ),
      subtitle: Text(
        value,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
      ),
    );
  }
}
