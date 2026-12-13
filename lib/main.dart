import 'package:belajar_flutter_mi2c/api/providers/meal_provider.dart';
import 'package:belajar_flutter_mi2c/api/views/meal_page.dart';
import 'package:belajar_flutter_mi2c/api_standart/pages/category_meal.dart';
import 'package:belajar_flutter_mi2c/api_standart/pages/register_page.dart';
import 'package:belajar_flutter_mi2c/data/detail_page.dart';
import 'package:belajar_flutter_mi2c/data/grid_view_page.dart';
import 'package:belajar_flutter_mi2c/data/list_view_page.dart';
import 'package:belajar_flutter_mi2c/form/form_nilai_mhs_page.dart';
import 'package:belajar_flutter_mi2c/map/custom_map.dart';
import 'package:belajar_flutter_mi2c/map/single_map_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => MealProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const RegisterPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
