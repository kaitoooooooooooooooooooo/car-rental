import 'package:car_rent_client/src/app_shell.dart';
import 'package:car_rent_client/src/features/authentication/data/auth_repository.dart';
import 'package:car_rent_client/src/features/authentication/data/user_repository.dart';
import 'package:car_rent_client/src/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileMenu extends ConsumerWidget {
  const ProfileMenu({super.key});

  Widget buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        title,
        style: GoogleFonts.manrope(
          color: context.colors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  void comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: context.colors.surface,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 110),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: Text(
            'Coming soon',
            style: GoogleFonts.manrope(color: context.colors.textPrimary),
          ),
        ),
      );
  }

  Widget buildTile(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap, {
    Widget? trailing,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: context.colors.textPrimary,
              child: Icon(icon, size: 22, color: context.colors.surfaceLow),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.manrope(
                  color: context.colors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            trailing ??
                Icon(Icons.chevron_right, color: context.colors.textSecondary),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void soon() => comingSoon(context);

    Future<void> logOut() async {
      await ref.read(authRepositoryProvider).signOut();
      ref.read(tabIndexProvider.notifier).select(0);
    }

    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;

    Future<void> setDark(bool dark) async {
      final user = ref.read(authRepositoryProvider).currentUser;
      if (user == null) return;
      await ref
          .read(userRepositoryProvider)
          .updateThemeMode(user.uid, dark ? ThemeMode.dark : ThemeMode.light);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildSectionTitle(context, 'General'),
          buildTile(context, Icons.history, 'Previous Rent', soon),
          buildTile(context, Icons.notifications_none, 'Notification', soon),
          buildTile(
            context,
            Icons.handshake_outlined,
            'Connected to Rivano Partnerships',
            soon,
          ),
          buildSectionTitle(context, 'Support'),
          buildTile(
            context,
            isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            'Dark Mode',
            () => setDark(!isDark),
            trailing: Switch(
              value: isDark,
              onChanged: setDark,
              activeThumbColor: context.colors.onAccent,
              activeTrackColor: context.colors.accent,
            ),
          ),
          buildTile(context, Icons.translate, 'Languages', soon),
          buildTile(context, Icons.person_add_alt, 'Invite Friends', soon),
          buildTile(context, Icons.headset_mic_outlined, 'Help Support', soon),
          buildTile(context, Icons.logout, 'Log out', logOut),
        ],
      ),
    );
  }
}
