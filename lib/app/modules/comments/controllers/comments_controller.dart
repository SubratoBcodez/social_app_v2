import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../data/models/comments.dart';

class CommentsController extends GetxController {
  final comments = <Comment>[
    Comment(
      username: 'amy_jasus',
      content:
          'In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate',
      avatarUrl:
          'https://images.unsplash.com/photo-1494790108755-2616b332c108?w=150',
      timeAgo: '3h',
      likes: 3,
      replies: 1,
      repliesList: [Comment(
        username: 'amy_jasus',
        content:
        'In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate',
        avatarUrl:
        'https://images.unsplash.com/photo-1494790108755-2616b332c108?w=150',
        timeAgo: '3h',
        likes: 3,
        replies: 0,
      )]
    ),
    Comment(
      username: 'moreira_25',
      content:
          'What a amazing design that is personally i would love your artwork.',
      avatarUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      timeAgo: '4h',
      likes: 10,
      replies: 0,
      isLiked: true,
    ),
    Comment(
      username: 'kiaracourses',
      content: 'Are you looking for designs?',
      avatarUrl:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150',
      timeAgo: '4h',
      likes: 10,

      repliesList: [Comment(
        username: 'amy_jasus',
        content:
        'In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate',
        avatarUrl:
        'https://images.unsplash.com/photo-1494790108755-2616b332c108?w=150',
        timeAgo: '3h',
        likes: 3,
        replies: 0,
      ),
        Comment(
        username: 'amy_jasus',
        content:
        'In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate',
        avatarUrl:
        'https://images.unsplash.com/photo-1494790108755-2616b332c108?w=150',
        timeAgo: '3h',
        likes: 3,
        replies: 0,
      )],
      replies: 2,
    ),
    Comment(
      username: 'chooeselife',
      content: 'i\'ll contact you ohk.',
      avatarUrl:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
      timeAgo: '3h',
      likes: 10,
      replies: 0,
      isLiked: true,
    ),
    Comment(
      username: 'amy_jasus',
      content:
          'In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate.',
      avatarUrl:
          'https://images.unsplash.com/photo-1494790108755-2616b332c108?w=150',
      timeAgo: '1 day ago',
      likes: 10,
      replies: 0,
    ),
  ].obs;

  void toggleLike(int index) {
    final comment = comments[index];
    comments[index] = Comment(
      username: comment.username,
      content: comment.content,
      avatarUrl: comment.avatarUrl,
      timeAgo: comment.timeAgo,
      likes: comment.isLiked ? comment.likes - 1 : comment.likes + 1,
      replies: comment.replies,
      isLiked: !comment.isLiked,
    );
  }

  // Observable lists for UI state
  RxList<bool> showReplies = <bool>[].obs;
  RxList<bool> showReplyInput = <bool>[].obs;
  var selectIndex = 0.obs;
  List<TextEditingController> replyControllers = [];
  TextEditingController commentController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Initialize the lists when comments are loaded
    _initializeUIState();
  }

  void _initializeUIState() {
    showReplies.value = List.filled(comments.length, false);
    showReplyInput.value = List.filled(comments.length, false);
    replyControllers = List.generate(
      comments.length,
      (index) => TextEditingController(),
    );
  }

  void toggleRepliesVisibility(int commentIndex) {
    showReplies[commentIndex] = !showReplies[commentIndex];
  }

  void toggleReplyInput(int commentIndex) {
    showReplyInput[commentIndex] = !showReplyInput[commentIndex];
    selectIndex.value = commentIndex;
  }

  void submitReply(int commentIndex) {
    final replyText = replyControllers[commentIndex].text.trim();
    if (replyText.isNotEmpty) {
      // Add your reply submission logic here
      // Example: call API to submit reply

      // Clear the input
      replyControllers[commentIndex].clear();
      showReplyInput[commentIndex] = false;
    }
  }

  void toggleReplyLike(int commentIndex, int replyIndex) {
    // Add your reply like toggle logic here
    // Example: update the reply's like status
  }
}
