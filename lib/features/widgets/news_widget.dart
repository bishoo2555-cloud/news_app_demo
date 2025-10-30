import 'package:flutter/material.dart';
import 'package:news_app/core/api/dio_api_manager.dart';
import 'package:news_app/features/widgets/news_item.dart';
import '../models/SourceResponce.dart';
import '../models/articalesResponse.dart';

class NewsWidget extends StatefulWidget {
  final Source source;

  const NewsWidget({
    required this.source,
    super.key
  });

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  final List<Articles> _newsList = [];
  int _currentPage = 1;
  bool _isLoading = false;
  bool _hasMoreData = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadNews();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      if (!_isLoading && _hasMoreData) {
        _loadNews();
      }
    }
  }

  Future<void> _loadNews() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await DioApiManager().getNews(
        newsId:
        widget.source.id ?? '',
      );

      if (response.status == 'ok') {
        final newArticles = response.articles ?? [];

        setState(() {
          _newsList.addAll(newArticles);
          _currentPage++;
          _isLoading = false;

          if (newArticles.isEmpty || newArticles.length < 20) {
            _hasMoreData = false;
          }
        });
      } else {
        setState(() {
          _isLoading = false;
          _hasMoreData = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_newsList.isEmpty && _isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).focusColor,
        ),
      );
    }

    if (_newsList.isEmpty && !_isLoading) {
      return const Center(child: Text('No news available'));
    }

    return ListView.builder(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      shrinkWrap: false,

      itemCount: _newsList.length + 1,
      itemBuilder: (context, index) {
        if (index < _newsList.length) {
          return NewsItem(news: _newsList[index]);
        }
        else if (_isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: CircularProgressIndicator(),
            ),
          );
        }
        else if (!_hasMoreData) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('No more news'),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}