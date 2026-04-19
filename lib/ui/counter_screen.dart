import 'package:bloc_app/bloc/counter/counter_bloc.dart';
import 'package:bloc_app/bloc/counter/counter_events.dart';
import 'package:bloc_app/bloc/counter/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Screen'),
      ),
      body: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: [

          BlocBuilder<CounterBloc,CounterState>(builder: 
          (context,state){
            return  Text(state.counter.toString(),style: TextStyle(fontSize: 20),);
          },
          
          ),
          Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              ElevatedButton(onPressed: (){
                context.read<CounterBloc>().add(IncrementCounter());
              }
              , child: Text("Increment")),
              const SizedBox(width: 20,),
              ElevatedButton(onPressed: (){
                context.read<CounterBloc>().add(DecrementCounter());
              }, child: Text("Decrement"))
            ],
          )
        ],
      ),
    );
  }
}