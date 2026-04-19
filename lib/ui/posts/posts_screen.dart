import 'package:bloc_app/bloc/posts/posts_bloc.dart';
import 'package:bloc_app/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostsBloc>().add(PostsFetched());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
      ),
      body: BlocBuilder<PostsBloc, PostState>(
        builder: (context, state) {
          return switch(state.postStatus){
            PostStatus.loading => const Center(child: CircularProgressIndicator()),
            PostStatus.success => ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (context, index) {
                final post = state.posts[index];
                return ListTile(
                  title: Text(post.title!),
                  subtitle: Text(post.body!),
                );
              },
            ),
            PostStatus.failure => Center(child: Text(state.errorMessage ?? 'An error occurred')),
          };
        },
      ),
    );
  }
}