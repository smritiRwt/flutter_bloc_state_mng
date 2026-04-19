import 'dart:io';

import 'package:bloc_app/bloc/image_picker/image_bloc.dart';
import 'package:bloc_app/bloc/image_picker/image_events.dart';
import 'package:bloc_app/bloc/image_picker/image_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImagePickerScreen extends StatefulWidget {
  const ImagePickerScreen({super.key});

  @override
  State<ImagePickerScreen> createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<ImageBloc, ImageState>(
          builder: (context, state) {
            return state.imageFile==null?
            Center(child:InkWell(
              onTap:(){
                context.read<ImageBloc>().add(PickImageFromCamera()); 
              },
              child: CircleAvatar(
                child: Icon(Icons.camera),
              ),
            )):
            Image.file(File(state.imageFile!.path)) ;
          },
        ),
      )
    );
  }
}