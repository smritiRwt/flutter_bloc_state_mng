import 'package:bloc/bloc.dart';
import 'package:bloc_app/models/post_model.dart';
import 'package:bloc_app/repository/post_repository.dart';
import 'package:bloc_app/utils/enums.dart';
import 'package:equatable/equatable.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostState> {
  final PostRepository postRepository;
    PostsBloc(this.postRepository):super(const PostState()){
      on<PostsFetched>(_onPostsFetched);
    }

    void _onPostsFetched(PostsFetched event, Emitter<PostState> emit) async {
      print('PostsFetched event triggered');
      emit(state.copyWith(postStatus: PostStatus.loading));
      try {
        final value = await postRepository.fetchPosts();
        print('Fetched ${value.length} posts successfully');
        emit(state.copyWith(postStatus: PostStatus.success, posts: value, errorMessage: null));
      } catch (error) {
        print('Error in fetching posts: $error');
        emit(state.copyWith(postStatus: PostStatus.failure, errorMessage: error.toString()));
      }
    }
}
