import 'package:flutter/material.dart';

class ApiHandler<T> extends StatefulWidget {
  final Future<T> Function() futureBuilder; // دالة بتجيب الـAPI (مش الـFuture نفسه)
  final Widget Function(T data) builder;

  const ApiHandler({
    super.key,
    required this.futureBuilder,
    required this.builder,
  });

  @override
  State<ApiHandler<T>> createState() => _ApiHandlerState<T>();
}

class _ApiHandlerState<T> extends State<ApiHandler<T>> {
  late Future<T> _future;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _future = widget.futureBuilder();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        // 🌀 حالة التحميل
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // ❌ حالة الخطأ
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Something went wrong, please try again'),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _loadData, // 🔁 يعمل setState ويعيد التحميل
                  child: const Text('Try Again'),
                ),
              ],
            ),
          );
        }

        // ✅ الحالة الطبيعية (بيانات موجودة)
        final data = snapshot.data;
        if (data == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('No data found'),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _loadData,
                  child: const Text('Reload'),
                ),
              ],
            ),
          );
        }

        return widget.builder(data);
      },
    );
  }
}
