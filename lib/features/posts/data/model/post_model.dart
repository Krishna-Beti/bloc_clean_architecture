import 'package:bloc_clean_architecture/features/posts/domain/entities/post.dart';

class PostModel extends PostEntity {
  PostModel({
    required super.posts,
    required super.total,
    required super.skip,
    required super.limit,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      posts: (json['posts'] as List)
          .map((post) => PostList.fromJson(post as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int,
      skip: json['skip'] as int,
      limit: json['limit'] as int,
    );
  }
}

class PostList extends PostsListEntity {
  PostList({required super.id, required super.title, required super.reactions, required super.userId});

  factory PostList.fromJson(Map<String, dynamic> json) {
    return PostList(
      id: json['id'] as int,
      title: json['title'] as String,
      reactions: PostReaction.fromJson(json['reactions'] as Map<String, dynamic>),
      userId: json['userId'] as int,
    );
  }

}

class PostReaction extends PostReactionsEntity {
  PostReaction({required super.likes, required super.dislikes});

  factory PostReaction.fromJson(Map<String, dynamic> json) {
    return PostReaction(
      likes: json['likes'] as int,
      dislikes: json['dislikes'] as int,
    );
  }
}