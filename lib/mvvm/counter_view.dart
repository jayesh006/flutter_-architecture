import 'package:flutter/material.dart';
import 'package:flutter_architectures/mvvm/counter_model.dart';
import 'package:flutter_architectures/mvvm/counter_viewmodel.dart';

class CounterPageView extends StatefulWidget {
  const CounterPageView({super.key});

  @override
  State<CounterPageView> createState() => _CounterPageViewState();
}

class _CounterPageViewState extends State<CounterPageView> {
  final CounterViewModel viewModel = CounterViewModel(CounterModel());

  @override
  void initState() {
    super.initState();
    viewModel.onCounterChanged = () => setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MVVMs Pattern")),
      body: Center(
        child: Text("${viewModel.counter}", style: TextStyle(fontSize: 40.0)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => viewModel.increment(),
        tooltip: "Increment",
        child: Icon(Icons.add),
      ),
    );
  }
}
