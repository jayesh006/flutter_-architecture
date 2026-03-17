import 'package:flutter/material.dart';
// import 'package:flutter_architectures/mcv_pattern/view.dart';
import 'package:flutter_architectures/mvvm/counter_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: HomePageView(),  // MVC patter
      home: CounterPageView(),
    );
  }
}

