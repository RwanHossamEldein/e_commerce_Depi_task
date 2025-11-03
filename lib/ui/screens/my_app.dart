import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskapi/data/items_data.dart';
import 'package:taskapi/ui/screens/items.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ItemsDatas>(
      create: (BuildContext context) => ItemsDatas(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Items()),
    );
  }
}
