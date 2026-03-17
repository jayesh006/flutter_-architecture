import 'package:flutter/material.dart';
import 'package:flutter_architectures/bloc_pattern/pages/counter_page.dart';
// import 'package:flutter_architectures/mcv_pattern/view.dart';
import 'package:flutter_architectures/mvvm/counter_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc_pattern/bloc/counter_bloc.dart';

void main() {
  runApp(
    BlocProvider(create: (context) => CounterBloc(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: HomePageView(),  // MVC patter
      // home: CounterPageView(),  //MVVM pattern


      title: "Flutter bloc Example",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CounterPage(),
    );
  }
}
