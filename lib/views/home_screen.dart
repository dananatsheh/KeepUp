// Home screen showing trending articles and search
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../controllers/news_controller.dart';
import '../models/article_model.dart';
import '../widgets/article_card.dart';
import '../widgets/custom_drawer.dart';
import 'communities_screen.dart';
import 'article_detail_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';
  List<ArticleModel> searchResults = [];
  bool isSearching = false;

  void onSearch(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        isSearching = false;
        searchResults = [];
      } else {
        isSearching = true;
        searchResults = NewsController.searchArticles(query);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List<ArticleModel> trending = NewsController.getTrendingArticles();

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const CustomDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: Text(
          'KEEPUP',
          style: GoogleFonts.shareTechMono(
            color: AppColors.accent,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 6,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.accent),
        leading: Builder(
          builder: (context) => GestureDetector(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/logo.png'),
            ),
          ),
        ),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.accent.withValues(alpha: 0.3),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.accent.withValues(alpha: 0.4)),
                      color: AppColors.surface,
                    ),
                    child: TextField(
                      onChanged: onSearch,
                      style: GoogleFonts.shareTechMono(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                      ),
                      decoration: InputDecoration(
                        hintText: '// search articles...',
                        hintStyle: GoogleFonts.shareTechMono(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                        prefixIcon: const Icon(Icons.search, color: AppColors.accent, size: 18),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (!isSearching) ...[
                    Row(
                      children: [
                        Container(width: 3, height: 16, color: AppColors.accent),
                        const SizedBox(width: 8),
                        Text(
                          'TRENDING',
                          style: GoogleFonts.shareTechMono(
                            color: AppColors.accent,
                            fontSize: 13,
                            letterSpacing: 4,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      height: 1,
                      color: AppColors.accent.withValues(alpha: 0.2),
                      margin: const EdgeInsets.only(bottom: 16),
                    ),
                  ],
                  if (isSearching) ...[
                    Row(
                      children: [
                        Container(width: 3, height: 16, color: AppColors.accent),
                        const SizedBox(width: 8),
                        Text(
                          'SEARCH RESULTS',
                          style: GoogleFonts.shareTechMono(
                            color: AppColors.accent,
                            fontSize: 13,
                            letterSpacing: 4,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      height: 1,
                      color: AppColors.accent.withValues(alpha: 0.2),
                      margin: const EdgeInsets.only(bottom: 16),
                    ),
                    searchResults.isEmpty
                        ? Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.divider),
                        color: AppColors.surface,
                      ),
                      child: Center(
                        child: Text(
                          '// no results found.',
                          style: GoogleFonts.shareTechMono(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    )
                        : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: searchResults.length,
                      itemBuilder: (context, index) {
                        return ArticleCard(
                          article: searchResults[index],
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ArticleDetailScreen(
                                  article: searchResults[index],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                  if (!isSearching)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: trending.length,
                      itemBuilder: (context, index) {
                        return ArticleCard(
                          article: trending[index],
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ArticleDetailScreen(
                                  article: trending[index],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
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
          currentIndex: 0,
          onTap: (index) {
            if (index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CommunitiesScreen()),
              );
            } else if (index == 2) {
              Navigator.push(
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