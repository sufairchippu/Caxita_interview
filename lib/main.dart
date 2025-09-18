import 'package:flutter/material.dart';
import 'package:interview_caxita/core/router/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interview_caxita/features/result/data/data_source/data_local_source.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DataLocalSource().database; //sql implimenting
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: approuter,
      title: 'Flight App',
      debugShowCheckedModeBanner: false,
    );
  }
}
