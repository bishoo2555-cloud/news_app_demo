import 'package:flutter/material.dart';
import 'package:news_app/features/drawer/reusable/drawer_reusable.dart';
import 'package:news_app/utils/app_assets.dart';
import 'package:news_app/utils/app_color.dart';
import 'package:news_app/utils/app_style.dart';
import 'package:provider/provider.dart';

import '../../core/provider/theme/theme_provider.dart';
import '../screens/home_screen.dart';


class DrawerDetails extends StatelessWidget {
  VoidCallback onDrawerItemclick ;
   DrawerDetails({
     required this.onDrawerItemclick ,
     super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Column(
      spacing: height * .015,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: AppColor.white,
          width: double.infinity,
          height: height * .194,
          child: Center(
            child: Text('News App', style: AppStyle.med24black),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            spacing: height * .015,
            children: [
              InkWell(
                onTap:() {
                  onDrawerItemclick();
                  HomeScreen.searchController.clear();
                  HomeScreen.isSearching = false;
                  HomeScreen.searchResult = null;
                },
                child: Row(
                  children: [
                    Image.asset(AppAssets.homeIcon),
                    SizedBox(width: width * .03),
                    Text('Go To Home', style: AppStyle.bold20White),
                  ],
                ),
              ),
              Divider(
                indent: width * .1,
                endIndent: width * .1,
              ),

              DrawerReusable(
                text: 'Theme',
                image: AppAssets.themeIcon,
                selected: themeProvider.isDark ? 'Dark' : 'Light',
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    builder: (context) {
                      return Container(
                        decoration: BoxDecoration(
                          color: AppColor.black.withOpacity(0.9),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Choose Theme',
                                style: AppStyle.bold20White),
                            const SizedBox(height: 20),
                            ListTile(
                              leading: const Icon(Icons.wb_sunny_outlined,
                                  color: Colors.white),
                              title: const Text('Light',
                                  style: TextStyle(color: Colors.white)),
                              onTap: () {
                                themeProvider.setTheme(false);
                                Navigator.pop(context);
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.nightlight_round,
                                  color: Colors.white),
                              title: const Text('Dark',
                                  style: TextStyle(color: Colors.white)),
                              onTap: () {
                                themeProvider.setTheme(true);
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
              Divider(
                indent: width * .1,
                endIndent: width * .1,
              ),


              DrawerReusable(
                text: 'Language',
                image: AppAssets.languageIcon,
                selected: 'English',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
