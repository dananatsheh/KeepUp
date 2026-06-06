// Model class for a news article
class ArticleModel {
  String id;
  String title;
  String description;
  String content;
  String imageUrl;
  String communityId;
  String date;
  bool isTrending;
  bool isBookmarked;

  ArticleModel({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.communityId,
    required this.date,
    this.isTrending = false,
    this.isBookmarked = false,
  });
}