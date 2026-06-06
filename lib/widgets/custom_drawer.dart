// Side navigation drawer for the app
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../views/home_screen.dart';
import '../views/communities_screen.dart';
import '../views/profile_screen.dart';
import '../views/bookmarks_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppColors.accent.withValues(alpha: 0.3)),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 40,
                        color: AppColors.accent,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'KEEPUP',
                        style: GoogleFonts.shareTechMono(
                          color: AppColors.accent,
                          fontSize: 22,
                          letterSpacing: 6,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
                      color: AppColors.cardColor,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SUBJECT //',
                          style: GoogleFonts.shareTechMono(
                            color: AppColors.textSecondary,
                            fontSize: 9,
                            letterSpacing: 3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Dana Eyad Natsheh',
                          style: GoogleFonts.shareTechMono(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Intelligent Systems Eng.',
                          style: GoogleFonts.shareTechMono(
                            color: AppColors.accent,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Middle East University',
                          style: GoogleFonts.shareTechMono(
                            color: AppColors.textSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _drawerItem(context, 'HOME', Icons.home_outlined, () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            }),
            _drawerItem(context, 'COMMUNITIES', Icons.groups_outlined, () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CommunitiesScreen()),
              );
            }),
            _drawerItem(context, 'PROFILE', Icons.person_outline, () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            }),
            _drawerItem(context, 'SAVED ARTICLES', Icons.bookmark_outline, () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const BookmarksScreen()),
              );
            }),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.accent.withValues(alpha: 0.2)),
                ),
              ),
              child: Text(
                '// KEEPUP v1.0.0\n// Engineering News Platform',
                style: GoogleFonts.shareTechMono(
                  color: AppColors.textSecondary,
                  fontSize: 9,
                  height: 1.8,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.divider),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.accent, size: 18),
            const SizedBox(width: 16),
            Text(
              title,
              style: GoogleFonts.shareTechMono(
                color: AppColors.textPrimary,
                fontSize: 13,
                letterSpacing: 2,
              ),
            ),
            const Spacer(),
            Text(
              '>',
              style: GoogleFonts.shareTechMono(
                color: AppColors.accent,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}