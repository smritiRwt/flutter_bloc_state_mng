import 'package:bloc_app/bloc/counter/counter_bloc.dart';
import 'package:bloc_app/bloc/favourite_app/favourite_bloc.dart';
import 'package:bloc_app/bloc/image_picker/image_bloc.dart';
import 'package:bloc_app/bloc/posts/posts_bloc.dart';
import 'package:bloc_app/bloc/switch/switch_bloc.dart';
import 'package:bloc_app/repository/favourite_repository.dart';
import 'package:bloc_app/repository/post_repository.dart';
import 'package:bloc_app/ui/favourite_app/favourite_screen.dart';
import 'package:bloc_app/ui/posts/posts_screen.dart';
import 'package:bloc_app/utils/image_picker_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SwitchBloc()),
        BlocProvider(create: (_) => CounterBloc()),
        BlocProvider(create: (_)=>ImageBloc(ImagePickerUtils())),
        BlocProvider(create: (_)=>FavouriteBloc(FavouriteRepository())),
        BlocProvider(create: (_)=>PostsBloc(PostRepository()))

      ],
      child: MaterialApp(
        //themeMode: ThemeMode.dark,

        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            brightness: Brightness.dark,
            seedColor: Colors.deepPurple,
            
          ),
        ),
        home: const PostsScreen(),
      ),
    );
  }
}
