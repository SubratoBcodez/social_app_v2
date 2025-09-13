import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/themes/app_colors.dart';

import '../../../data/models/comments.dart';
import '../controllers/comments_controller.dart';

class CommentsViews extends GetView<CommentsController> {
  const CommentsViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: Image.asset("assets/icons/icons8-close-100.png",height: 30,color: AppColors.white,),
          onPressed: () => Get.back(),
        ),
        title: Expanded(
          child: Obx(() => Text(
            'Comments(${controller.comments.length})',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          )),
        ),
        centerTitle: true,
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.tune, color: Colors.black),
          //   onPressed: () {},
          // ),
        ],
      ),
      body: Column(
        children: [

          // Comments List
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Obx(() => ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: controller.comments.length,
                          itemBuilder: (context, index) {
                            final comment = controller.comments[index];
                            return _buildCommentItem(comment, index);
                          },
                        )),
                  ),

                  // Add Comment Section
                  Obx(()=>Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: Color(0xFFE5E5E5), width: 1),
                        ),
                      ),
                      child: Column(

                        children: [
                        if(controller.showReplyInput[controller.selectIndex.value])...[
                          Row(

                            children: [
                              Text("Reply on moneria_25's comment..."),
                              IconButton(onPressed: (){
                                controller.showReplyInput[controller.selectIndex.value] = false;
                              }, icon: Icon(Icons.cancel,size: 18,))
                            ],
                          ),
                        ] else ...[SizedBox(height: 20,)] ,
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 20,
                                backgroundImage: NetworkImage(
                                  'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextFormField(
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                    color: Color(0xFF333333),
                                  ),
                                  controller: controller.commentController,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.grey[100],
                                    hintText: controller.showReplyInput[controller.selectIndex.value] ? 'Write a reply...' : 'Write a Comment...',
                                    hintStyle: TextStyle(color: Colors.grey[600]),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(25),
                                      borderSide:
                                          BorderSide(color: Colors.grey[300]!),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(25),
                                      borderSide:
                                          BorderSide(color: Colors.grey[300]!),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(25),
                                      borderSide: const BorderSide(
                                          color: AppColors.primary),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 0,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: Image.asset("assets/icons/icons8-sent-100.png",height: 30,color: AppColors.white,)
                              ),
                            ],
                          ),
                          SizedBox(height: 20,)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentItem(Comment comment, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          // Main Comment
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage: NetworkImage(comment.avatarUrl),
                onBackgroundImageError: (exception, stackTrace) {},
                child: comment.avatarUrl.isEmpty
                    ? Icon(Icons.person, color: Colors.grey[600])
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      comment.username,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Color(0xFF333333),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            comment.content,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF666666),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          comment.timeAgo,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF999999),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Reply button
                        GestureDetector(
                          onTap: () => controller.toggleReplyInput(index),
                          child: Text(
                            'Reply',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (comment.replies > 0) ...[
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () =>
                                controller.toggleRepliesVisibility(index),
                            child: Obx(() => Text(
                                  controller.showReplies[index] == true
                                      ? 'Hide ${comment.replies} ${comment.replies == 1 ? 'Reply' : 'Replies'}'
                                      : 'View ${comment.replies} ${comment.replies == 1 ? 'Reply' : 'Replies'}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                )),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                children: [
                  GestureDetector(
                    onTap: () => controller.toggleLike(index),
                    child: Image.asset(
                      comment.isLiked ? "assets/icons/icons8-heart-100.png" : "assets/icons/icons8-heart-100.png",
                      color: comment.isLiked ? AppColors.red : AppColors.grey,
                      colorBlendMode: BlendMode.srcIn,
                      height: 24,
                    ),
                  ),
                  Text(
                    '${comment.likes}',
                    style: TextStyle(
                      fontSize: 12,
                      color: comment.isLiked ? AppColors.red : AppColors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),


          // Replies ListView
          Obx(() => controller.showReplies[index] == true &&
                  comment.repliesList?.isNotEmpty == true
              ? Container(
                  margin: const EdgeInsets.only(left: 56, top: 12),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: comment.repliesList?.length ?? 0,
                    itemBuilder: (context, replyIndex) {
                      final reply = comment.repliesList?[replyIndex];

                      if (reply == null) {
                        return const SizedBox.shrink();
                      }

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundImage:
                                  NetworkImage(reply.avatarUrl ?? ''),
                              onBackgroundImageError:
                                  (exception, stackTrace) {},
                              child: reply.avatarUrl?.isEmpty == true
                                  ? Icon(Icons.person,
                                      color: Colors.grey[600], size: 16)
                                  : null,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey[50],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      reply.username ?? 'Unknown User',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                        color: Color(0xFF333333),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      reply.content ?? 'No content',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF666666),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Text(
                                          reply.timeAgo ?? 'now',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Color(0xFF999999),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                      );
                    },
                  ),
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }
}
