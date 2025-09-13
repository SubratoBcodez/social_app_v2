class Comment {
  final String username;
  final String content;
  final String avatarUrl;
  final String timeAgo;
  final int likes;
  final int replies;
  final List<Comment>? repliesList;
  final bool isLiked;

  Comment({
    required this.username,
    required this.content,
    required this.avatarUrl,
    required this.timeAgo,
    required this.likes,
    this.replies = 0,
    this.repliesList,
    this.isLiked = false,
  });

  int get repliesCount => repliesList?.length ?? replies;
}

