part of 'posts_bloc.dart';

@immutable
sealed class PostsEvent {}

class GetPostsEvent extends PostsEvent {
  final String skip;
  final bool isPaginating;
  GetPostsEvent({required this.skip, required this.isPaginating});
}
