import 'package:flutter/material.dart';
import 'package:flutter_architectures/bloc_pattern/bloc/counter_bloc.dart';
import 'package:flutter_architectures/bloc_pattern/bloc/counter_event.dart';
import 'package:flutter_architectures/bloc_pattern/bloc/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter app Bloc"),),
      body: BlocBuilder<CounterBloc, CounterState>(builder: (context, state){
        return Center(
          child: Text("${state.value}", style: TextStyle(fontSize: 24.0),),
        );
      }),
      floatingActionButton: MyFloatingActionButton(),
    );
  }
}


class MyFloatingActionButton extends StatelessWidget {
  const MyFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(onPressed: ()=> BlocProvider.of<CounterBloc>(context).add(Increment()),tooltip: "Increment", child: Icon(Icons.add),),
        SizedBox(width: 10.0,),
        FloatingActionButton(onPressed: ()=> BlocProvider.of<CounterBloc>(context).add(Decrement()),tooltip: "Decrement", child: Icon(Icons.remove),),

      ],
    );
  }
}
