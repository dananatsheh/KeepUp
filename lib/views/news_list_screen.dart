// Screen showing articles for a specific community
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../controllers/news_controller.dart';
import '../models/article_model.dart';
import '../widgets/article_card.dart';
import 'article_detail_screen.dart';

class NewsListScreen extends StatefulWidget {
  final String communityId;
  final String communityName;

  const NewsListScreen({
    super.key,
    this.communityId = '',
    this.communityName = 'All News',
  });

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  String filter = 'All';

  @override
  Widget build(BuildContext context) {
    List<ArticleModel> articles = widget.communityId.isEmpty
        ? NewsController.articles
        : NewsController.getArticlesByCommunity(widget.communityId);

    List<ArticleModel> filtered = filter == 'Trending'
        ? articles.where((a) => a.isTrending).toList()
        : articles;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: Text(
          widget.communityName.toUpperCase(),
          style: GoogleFonts.shareTechMono(
            color: AppColors.accent,
            fontSize: 15,
            letterSpacing: 3,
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                Text(
                  'FILTER //',
                  style: GoogleFonts.shareTechMono(
                    color: AppColors.textSecondary,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => setState(() => filter = 'All'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: filter == 'All' ? AppColors.accent : Colors.transparent,
                      border: Border.all(
                        color: filter == 'All' ? AppColors.accent : AppColors.divider,
                      ),
                    ),
                    child: Text(
                      'ALL',
                      style: GoogleFonts.shareTechMono(
                        color: filter == 'All' ? AppColors.background : AppColors.textSecondary,
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => setState(() => filter = 'Trending'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: filter == 'Trending' ? AppColors.accent : Colors.transparent,
                      border: Border.all(
                        color: filter == 'Trending' ? AppColors.accent : AppColors.divider,
                      ),
                    ),
                    child: Text(
                      'TRENDING',
                      style: GoogleFonts.shareTechMono(
                        color: filter == 'Trending' ? AppColors.background : AppColors.textSecondary,
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 1,
            color: AppColors.accent.withValues(alpha: 0.2),
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
              child: Text(
                '// no articles found.',
                style: GoogleFonts.shareTechMono(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                return ArticleCard(
                  article: filtered[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ArticleDetailScreen(
                          article: filtered[index],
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
    );
  }
}