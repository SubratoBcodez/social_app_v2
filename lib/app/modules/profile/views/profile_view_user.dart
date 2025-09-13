import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:social_app/app/themes/app_colors.dart';

import '../controllers/profile_controller.dart';


class ProfileViewUser extends GetView<ProfileController> {
  const ProfileViewUser({super.key});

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
        title: const Text(
          'Profile',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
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
          // App Bar
          // Profile Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildProfileHeader(),
                  _buildProfileInfo(),
                  _buildActionButtons(),

                  _buildStatsRow(),

                  _buildTabBar(),

                  _buildPostsGrid(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      height: 240,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Mountain silhouette background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 200,
              decoration: const BoxDecoration(
                color: AppColors.green,
                image: DecorationImage(image: NetworkImage("https://images.unsplash.com/photo-1756471818388-af6aadafbf07?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),fit: BoxFit.cover),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),

                ),
              ),
            ),
          ),
          // Profile picture
          Positioned(
            bottom: 0,
            left: 20,
            child: Container(
              padding: EdgeInsets.all(1),
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary,
                  width: 3,
                ),
              ),
              child: CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.grey[300],
                  child: Image.asset(
                    "assets/images/Image.png",
                    fit: BoxFit.cover,
                  )),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildProfileInfo() {
    return Container(
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Maria Horiso',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'maria_horiso99',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.movie,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                const Text(
                  'Content creator & Filmmaker',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(
                  Icons.location_on,
                  size: 16,
                  color: Colors.red,
                ),
                const SizedBox(width: 4),
                const Text(
                  'Surabaya, Indonesia',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Center(
                  child: Text(
                    'Unfollow',
                    style: TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Image.asset(
                "assets/icons/icons8-email-100.png",
                color: Colors.black,
                height: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('120', 'Posts'),
          _buildStatItem('52.5K', 'Followers'),
          _buildStatItem('11', 'Following'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String count, String label) {
    return Container(
      color: AppColors.white,
      child: Column(
        children: [
          Text(
            count,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildTabItem("assets/icons/icons8-windows-10-100.png", true),
          //  _buildTabItem(Icons.video_library_outlined, false),
          _buildTabItem("assets/icons/icons8-bookmark-100.png", false),
        ],
      ),
    );
  }

  Widget _buildTabItem(String icon, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      width: Get.width/2-40,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: isSelected ? Colors.black : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Image.asset(
        icon,
        color: isSelected ? Colors.black : Colors.grey,
        height: 28,
      ),
    );
  }

  Widget _buildPostsGrid() {
    return Container(
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.5,
          ),
          itemCount: 11,
          itemBuilder: (context, index) {
            return _buildPostItem(index);
          },
        ),
      ),
    );
  }

  Widget _buildPostItem(int index) {
    // Sample post data
    final List<Map<String, dynamic>> posts = [
      {'views': '150K', 'color': Colors.yellow.shade700},
      {'views': '', 'color': Colors.grey.shade300},

      {'views': '234K', 'color': Colors.blue.shade300},
      {'views': '', 'color': Colors.grey.shade300},

      {'views': '234K', 'color': Colors.blue.shade300},
      {'views': '', 'color': Colors.grey.shade300},
      {'views': '', 'color': Colors.grey.shade400},
      {'views': '150K', 'color': Colors.yellow.shade700},
      {'views': '234K', 'color': Colors.blue.shade300},
      {'views': '', 'color': Colors.grey.shade500},
      {'views': '89K', 'color': Colors.green.shade600},
    ];

    return Container(
      decoration: BoxDecoration(
        color: posts[index]['color'],
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(image: NetworkImage("https://images.unsplash.com/photo-1756408263381-ed1488d9b1ea?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),fit: BoxFit.cover)
      ),
      child: Stack(
        children: [
          // View count overlay
          if (posts[index]['views'].isNotEmpty)
            Positioned(
              bottom: 4,
              left: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  posts[index]['views'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade300, width: 0.5),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.apps, false),
          _buildNavItem(Icons.edit_square, false),
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: Color(0xFFCDDC39),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add,
              color: Colors.black,
            ),
          ),
          _buildNavItem(Icons.video_library_outlined, false),
          _buildNavItem(Icons.person_outline, true),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, bool isSelected) {
    return Icon(
      icon,
      color: isSelected ? Colors.black : Colors.grey,
      size: 24,
    );
  }
}

class MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade400
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);

    // Create mountain silhouette
    path.lineTo(size.width * 0.2, size.height * 0.6);
    path.lineTo(size.width * 0.3, size.height * 0.4);
    path.lineTo(size.width * 0.4, size.height * 0.7);
    path.lineTo(size.width * 0.6, size.height * 0.3);
    path.lineTo(size.width * 0.8, size.height * 0.5);
    path.lineTo(size.width, size.height * 0.2);
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}