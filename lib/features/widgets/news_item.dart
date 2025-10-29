import 'package:flutter/material.dart';
import 'package:news_app/utils/app_color.dart';
import 'package:news_app/utils/app_style.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/articalesResponse.dart';

class NewsItem extends StatefulWidget {
  Articles news;
  NewsItem({
    required this.news,
    super.key,
  });

  @override
  State<NewsItem> createState() => _NewsItemState();
}

class _NewsItemState extends State<NewsItem> {
  @override
  Widget build(BuildContext context) {
    String timeString = widget.news.publishedAt.toString();
    DateTime time = DateTime.parse(timeString);
    Duration diff = DateTime.now().difference(time);
    int hours = diff.inHours;

    String result = '$hours hour${hours == 1 ? '' : 's'} ago';

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * .05, vertical: height * .015),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).focusColor),
      ),
      child: InkWell(
        onTap: showModalBtmSheet,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: widget.news.urlToImage ?? '',
                progressIndicatorBuilder: (context, url, downloadProgress) =>
                    Center(child: Container(
                      margin: EdgeInsets.all(10),
                      child: CircularProgressIndicator(
                      color: AppColor.gray
                      , value: downloadProgress.progress),
                    )),
                errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
              ),
            ),
            SizedBox(height: height * .01),
            Text(widget.news.title ?? '', style: Theme.of(context).textTheme.bodySmall),
            SizedBox(height: height * .01),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text('By : ${widget.news.author}', style: AppStyle.med12gray),
                ),
                Text(result),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void showModalBtmSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).primaryColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final height = MediaQuery.of(context).size.height;
        final desc = widget.news.content ?? '';
        final maxChars = 200;
        final remaining = desc.length > maxChars ? desc.length - maxChars : 0;

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: CachedNetworkImage(
                    imageUrl: widget.news.urlToImage ?? '',
                    fit: BoxFit.cover,
                    height: height * .25,
                    width: double.infinity,
                    progressIndicatorBuilder: (context, url, downloadProgress) =>
                        Center(
                          child: Container(
                            margin: const EdgeInsets.all(10),
                            child: CircularProgressIndicator(
                              color: AppColor.gray,
                              value: downloadProgress.progress,
                            ),
                          ),
                        ),
                    errorWidget: (context, url, error) =>
                    const Center(child: Icon(Icons.error)),
                  ),
                ),
                SizedBox(height: height * .02),
                Text(widget.news.description ?? '', style: Theme.of(context).textTheme.bodySmall),
                SizedBox(height: height * .02),
                Text(
                  desc.length > maxChars ? desc.substring(0, maxChars) + '...' : desc,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (remaining > 0)
                  Text(
                    '[$remaining chars left]',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                SizedBox(height: height * .02),
                ElevatedButton(
                  onPressed: () async {
                    final url = widget.news.url ?? '';
                    if (url.isEmpty) return;
                    final uri = Uri.parse(url);
                    final success = await launchUrl(
                      uri,
                      mode: LaunchMode.inAppWebView,
                    );

                    if (!success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Could not open the article try again '),
                        ),
                      );
                    }
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).focusColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(
                    'View Full Article',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
