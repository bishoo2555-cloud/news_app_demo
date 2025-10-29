import 'package:news_app/utils/app_assets.dart';

class CatModel {
  String id;
  String title;
  String image;
  CatModel({
    required this.id,
    required this.title,
    required this.image,
  });

  static List<CatModel> getCatList(bool isDark) {
    return [
      CatModel(
        id: 'general',
        title: 'General',
        image: isDark ? AppAssets.generalDark : AppAssets.generalLight,
      ),
      CatModel(
        id: 'business',
        title: 'Business',
        image: isDark ? AppAssets.businessDark : AppAssets.businessLight,
      ),
      CatModel(
        id: 'sports',
        title: 'Sports',
        image: isDark ? AppAssets.sportDark : AppAssets.sportLight,
      ),
      CatModel(
        id: 'technology',
        title: 'Technology',
        image: isDark ? AppAssets.techDark : AppAssets.techLight,
      ),
      CatModel(
        id: 'entertainment',
        title: 'Entertainment',
        image: isDark ? AppAssets.entertainmentDark : AppAssets.entertainmentLight,
      ),
      CatModel(
        id: 'health',
        title: 'Health',
        image: isDark ? AppAssets.healthDark : AppAssets.healthLight,
      ),
      CatModel(
        id: 'science',
        title: 'Science',
        image: isDark ? AppAssets.scienceDark : AppAssets.scienceLight,
      ),
    ];
  }
}
