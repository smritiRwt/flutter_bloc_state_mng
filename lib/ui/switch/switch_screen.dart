import 'package:bloc_app/bloc/switch/switch_bloc.dart';
import 'package:bloc_app/bloc/switch/switch_events.dart';
import 'package:bloc_app/bloc/switch/switch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchScreen extends StatefulWidget {
  const SwitchScreen({super.key});

  @override
  State<SwitchScreen> createState() => _SwitchScreenState();
}

class _SwitchScreenState extends State<SwitchScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Padding(
        padding: EdgeInsets.all(5)
,
child: Column(
  children: [
    Row(
      children: [
         Text("Notifications"),
        BlocBuilder<SwitchBloc,SwitchState>(
          builder: (context,state){
              return Switch(value: state.isNotificationEnabled
              , onChanged: (newValue){
                  context.read<SwitchBloc>().add(EnableOrDisableNotification());
              });
        })
      ],
    ),
    const SizedBox(height: 20,),
     BlocBuilder<SwitchBloc,SwitchState>(
          builder: (context,state){
              return  Container(
      height: 200,
      color: Colors.red.withOpacity(state.slider)
    );
        })
   ,
    const SizedBox(height: 50,),
     BlocBuilder<SwitchBloc,SwitchState>(
          builder: (context,state){
              return Slider(value: 
              state.slider, onChanged: (newValue){
                print(newValue);
                context.read<SwitchBloc>().add(SliderEvent(slider: newValue));
              });
        })
  ],
),
      ),
    );
  }
}