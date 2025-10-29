import 'package:flutter/material.dart';

import 'SourceResponce.dart';

class SourceName extends StatelessWidget {
  Source source;
  bool isSlected;
  SourceName({required this.source, required this.isSlected, super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      source.name ?? '',
      style: isSlected == true
          ? Theme.of(context).textTheme.bodySmall
          : Theme.of(context).textTheme.bodyMedium,
    );
  }
}
