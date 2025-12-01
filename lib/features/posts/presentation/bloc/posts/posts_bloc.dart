import 'package:bloc/bloc.dart';
import 'package:bloc_clean_architecture/features/posts/domain/entities/post.dart';
import 'package:bloc_clean_architecture/features/posts/domain/usecases/get_posts.dart';
import 'package:meta/meta.dart';

part 'posts_event.dart';

part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostState> {
  final GetPosts getPosts;

  PostsBloc({required this.getPosts}) : super(PostState()) {
    on<GetPostsEvent>((event, emit) async {
      if(event.isPaginating) {
        emit(state.copyWith(isLazyLoading: true));
      }
      else {
        emit(state.copyWith(isLoading: true, posts: []));
      }
      var response = await getPosts(event.skip);
      print("=========== Response +++++++++++++ $response");
      response.fold(
        (l) => emit(state.copyWith(errorMessage: l.message, isLoading: false, )),
        (r) {
          emit(state.copyWith(
            isLoading: false,
            isLazyLoading: false,
            posts: state.posts + (r.posts ?? []),
            errorMessage: ""
          ));
        }
      );
    });
  }
}
