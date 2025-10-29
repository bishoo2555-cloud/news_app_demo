import 'package:flutter/material.dart';
import 'package:news_app/features/widgets/news_widget.dart';
import 'package:news_app/utils/app_color.dart';

import '../models/SourceResponce.dart';
import '../models/source_name.dart';

class SourceTabBar extends StatefulWidget {
  final List<Source> sourceList;

  const SourceTabBar({
    super.key,
    required this.sourceList
  });

  @override
  State<SourceTabBar> createState() => _SourceTabBarState();
}

class _SourceTabBarState extends State<SourceTabBar> {
  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourceList.length,
      child: Column(
        children: [
          TabBar(
            onTap: (index) {
              selectedindex = index;
              setState(() {});
            },
            tabAlignment: TabAlignment.start,
            indicatorColor: Theme.of(context).focusColor,
            dividerColor: AppColor.transparent,
            isScrollable: true,
            tabs: widget.sourceList.map((source) {
              return SourceName(
                source: source,
                isSlected: selectedindex == widget.sourceList.indexOf(source),
              );
            }).toList(),
          ),

          Expanded(
            child: TabBarView(
              children: widget.sourceList.map((source) {
                return NewsWidget(source: source);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}