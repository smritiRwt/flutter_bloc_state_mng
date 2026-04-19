part of 'posts_bloc.dart';

class PostState extends Equatable {
  final PostStatus postStatus;
  final List<PostModel> posts;
  final String? errorMessage;

  const PostState({
    this.postStatus = PostStatus.loading,
    this.posts = const <PostModel>[],
    this.errorMessage,
  });
  
  PostState copyWith({
    PostStatus? postStatus,
    List<PostModel>? posts, 
    String? errorMessage,
  }){
    return PostState(
      postStatus: postStatus ?? this.postStatus,
      posts: posts ?? this.posts,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [postStatus, posts, errorMessage ?? ''];
}



