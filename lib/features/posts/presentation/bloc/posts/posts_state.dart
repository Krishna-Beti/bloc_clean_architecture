part of 'posts_bloc.dart';

@immutable
final class PostState {
  final List<PostsListEntity> posts;
  final bool isLazyLoading;
  final bool isLoading;
  final String errorMessage;

  PostState({
    this.posts = const [],
    this.isLazyLoading = false,
    this.isLoading = false,
    this.errorMessage = ""
  });

  PostState copyWith({
    List<PostsListEntity>? posts,
    bool? isLazyLoading,
    bool? isLoading,
    String? errorMessage
  }) {
    return PostState(
        posts: posts ?? this.posts,
        isLazyLoading: isLazyLoading ?? this.isLazyLoading,
        errorMessage: errorMessage ?? this.errorMessage,
        isLoading: isLoading ?? this.isLoading
    );
  }
}