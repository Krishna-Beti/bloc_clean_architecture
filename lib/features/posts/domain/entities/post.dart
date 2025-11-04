class PostEntity {
  List<PostsListEntity>? posts;
  int? total;
  int? skip;
  int? limit;

  PostEntity({required this.posts, required this.total, required this.skip, required this.limit});
}

class PostsListEntity {
  int? id;
  String? title;
  PostReactionsEntity? reactions;
  int? userId;

  PostsListEntity({required this.id, required this.title, required this.reactions, required this.userId});

}

class PostReactionsEntity {
  int? likes;
  int? dislikes;

  PostReactionsEntity({required this.likes, required this.dislikes});

  PostReactionsEntity.fromJson(Map<String, dynamic> json) {
    likes = json['likes'];
    dislikes = json['dislikes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['likes'] = this.likes;
    data['dislikes'] = this.dislikes;
    return data;
  }
}
