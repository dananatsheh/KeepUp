// Screen showing all engineering communities
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../controllers/news_controller.dart';
import '../widgets/community_card.dart';
import '../widgets/custom_drawer.dart';
import 'news_list_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class CommunitiesScreen extends StatelessWidget {
  const CommunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const CustomDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: Text(
          'COMMUNITIES',
          style: GoogleFonts.shareTechMono(
            color: AppColors.accent,
            fontSize: 18,
            letterSpacing: 4,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.accent),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.accent.withValues(alpha: 0.3),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 3, height: 16, color: AppColors.accent),
                const SizedBox(width: 8),
                Text(
                  'SELECT YOUR FIELD',
                  style: GoogleFonts.shareTechMono(
                    color: AppColors.accent,
                    fontSize: 12,
                    letterSpacing: 3,
                  ),
                ),
              ],
            ),
            Container(
              height: 1,
              color: AppColors.accent.withValues(alpha: 0.2),
              margin: const EdgeInsets.only(top: 8, bottom: 16),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: NewsController.communities.length,
                itemBuilder: (context, index) {
                  return CommunityCard(
                    community: NewsController.communities[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => NewsListScreen(
                            communityId: NewsController.communities[index].id,
                            communityName: NewsController.communities[index].name,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.accent.withValues(alpha: 0.3)),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: AppColors.surface,
          selectedItemColor: AppColors.accent,
          unselectedItemColor: AppColors.textSecondary,
          selectedLabelStyle: GoogleFonts.shareTechMono(fontSize: 10, letterSpacing: 1),
          unselectedLabelStyle: GoogleFonts.shareTechMono(fontSize: 10, letterSpacing: 1),
          currentIndex: 1,
          onTap: (index) {
            if (index == 0) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            } else if (index == 2) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'HOME',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.groups_outlined),
              activeIcon: Icon(Icons.groups),
              label: 'COMMUNITIES',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'PROFILE',
            ),
          ],
        ),
      ),
    );
  }
}