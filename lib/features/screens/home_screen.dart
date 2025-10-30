import 'package:flutter/material.dart';
import 'package:news_app/core/api/dio_api_manager.dart';
import 'package:news_app/utils/app_color.dart';
import 'package:news_app/utils/app_style.dart';
import 'package:provider/provider.dart';

import '../../core/provider/theme/theme_provider.dart';
import '../drawer/drawer.dart';
import '../models/articalesResponse.dart';
import '../models/cat_select/cat_select.dart';
import '../models/cat_select/model/cat_model.dart';
import '../widgets/news_item.dart';
import 'cat_details.dart';

class HomeScreen extends StatefulWidget {
  static ArticalesResponse? searchResult;
  static bool isSearching = false;
  static TextEditingController searchController = TextEditingController();
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: HomeScreen.isSearching == true ?
        Padding(
          padding:  EdgeInsets.symmetric(vertical: height*.02),
          child: TextField(
            onSubmitted: (value) {
              if (value.isNotEmpty) {
                searchArticles(value);
              }
            },
            style: AppStyle.med12gray,
            cursorColor: Theme.of(context).focusColor,
            controller: searchController,
            maxLength: 500,
            autofocus: false,
            decoration: InputDecoration(
              hintText: 'Search anyThing' ,
              hintStyle: AppStyle.med12gray,
              counterText: '',
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        )
            :
        Text(
          selectedCat == null ? 'Home' : selectedCat!.title,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        actions: [
          if (HomeScreen.isSearching)
            IconButton(
              icon: Icon(Icons.close),
              onPressed: () {
                setState(() {
                  HomeScreen.searchResult = null;
                  HomeScreen.isSearching = false;
                  searchController.clear();
                });
              },
            ),
          if (selectedCat != null && !HomeScreen.isSearching)
            IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                setState(() {
                  HomeScreen.isSearching = !HomeScreen.isSearching;
                });
              },
            ),

        ]
      ),
      drawer: Drawer(
        backgroundColor: AppColor.primaryDarkColor,
        child: DrawerDetails(onDrawerItemclick: onDrawerItemclick),
      ),
      body: HomeScreen.searchResult != null
          ? ListView.builder(
        itemCount: HomeScreen.searchResult!.articles?.length ?? 0,
        itemBuilder: (context, index) {
          return NewsItem(news: HomeScreen.searchResult!.articles![index]);
        },
      )
          : selectedCat == null
          ? CatSelect(onCategoryItemClick: onCategoryItemClick)
          : CategoryDetails(catModel: selectedCat!),

    );
  }

  CatModel? selectedCat;

  void onCategoryItemClick(CatModel newSelecetedCat) {
    selectedCat = newSelecetedCat;
    setState(() {});
  }

  void onDrawerItemclick() {
    selectedCat = null;
    Navigator.pop(context);
    setState(() {});
  }
  Future<void> searchArticles(String query) async {
    try {
      var response = await DioApiManager().getItemBySearch(query);
      setState(() {
        HomeScreen.searchResult = response;
      });
    } catch (e) {
      print("Error while searching: $e");
    }
  }

}
