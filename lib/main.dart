import 'package:flutter/material.dart';
import 'package:my_food_app/src/app.dart';
import 'package:my_food_app/src/providers/food_app_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FoodAppProvider(),
      child: MyApp(),
    ),
  );
}


























