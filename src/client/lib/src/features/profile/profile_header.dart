import 'package:car_rent_client/src/features/authentication/data/auth_repository.dart';
import 'package:car_rent_client/src/features/authentication/data/user_repository.dart';
import 'package:car_rent_client/src/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileHeader extends ConsumerWidget {
  const ProfileHeader({super.key});

  final double coverHeight = 220;
  final double profileHeight = 128;

  Widget buildCoverImage() {
    return Image.asset(
      'assets/images/app/banner.jpg',
      width: double.infinity,
      height: coverHeight,
      fit: BoxFit.cover,
    );
  }

  Widget buildProfileImage(BuildContext context) {
    return CircleAvatar(
      radius: profileHeight / 2 + 4,
      backgroundColor: context.colors.background,
      child: CircleAvatar(
        radius: profileHeight / 2,
        backgroundImage: const AssetImage('assets/images/app/profile.jpg'),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final top = coverHeight - profileHeight / 2;
    final appUser = ref.watch(currentAppUserProvider).value;
    final authUser = ref.watch(authStateChangesProvider).value;
    final name =
        appUser?.fullName ?? authUser?.displayName ?? authUser?.email ?? '';

    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              margin: EdgeInsets.only(bottom: profileHeight / 2),
              child: buildCoverImage(),
            ),
            Positioned(top: top, child: buildProfileImage(context)),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: GoogleFonts.manrope(
            color: context.colors.textPrimary,
            fontSize: 26,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
