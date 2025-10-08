import 'package:flutter/material.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/extensions/context_extensions.dart';
import '../home/home_viewmodel.dart';

class PostCard extends StatelessWidget {
  final Map<String, dynamic> post;
  final HomeViewModel viewModel;

  const PostCard({super.key, required this.post, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final r = context.responsive;

    return Container(
      margin: r.paddingSymmetric(horizontal: 4.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E).withOpacity(0.5),
        borderRadius: BorderRadius.circular(r.radius(3.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header du post
          _buildPostHeader(context, r),

          // Image du post
          _buildPostImage(context, r),

          // Actions
          _buildPostActions(context, r),
        ],
      ),
    );
  }

  Widget _buildPostHeader(BuildContext context, r) {
    return Padding(
      padding: r.paddingAll(3.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: r.width(6.0),
            backgroundImage: AssetImage(post['image']!),
          ),
          SizedBox(width: r.spacing(AppSpacing.md)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      post['author']!,
                      style: TextStyle(
                        fontSize: r.fontSize(AppFontSizes.body),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    if (post['verified'] == true) ...[
                      SizedBox(width: r.spacing(1.0)),
                      Icon(
                        Icons.verified,
                        color: const Color(0xFF0084D6),
                        size: r.iconSize(4.0),
                      ),
                    ],
                  ],
                ),
                Text(
                  post['location']!,
                  style: TextStyle(
                    fontSize: r.fontSize(AppFontSizes.caption),
                    color: Colors.white.withOpacity(0.7),
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_horiz, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildPostImage(BuildContext context, r) {
    return Container(
      height: r.height(35.0),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(post['image']!),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildPostActions(BuildContext context, r) {
    return Container(
      padding: r.paddingAll(3.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.3),
            Colors.black.withOpacity(0.6),
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(r.radius(3.0)),
          bottomRight: Radius.circular(r.radius(3.0)),
        ),
      ),
      child: Row(
        children: [
          _buildActionButton(
            r,
            Icons.favorite_border,
            post['likes']!,
            () => viewModel.onPostLikePressed(post['author']!),
          ),
          SizedBox(width: r.spacing(AppSpacing.lg)),
          _buildActionButton(
            r,
            Icons.chat_bubble_outline,
            post['comments']!,
            () => viewModel.onPostCommentPressed(post['author']!),
          ),
          SizedBox(width: r.spacing(AppSpacing.lg)),
          _buildActionButton(
            r,
            Icons.send,
            '',
            () => viewModel.onPostSharePressed(post['author']!),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.bookmark_border, color: Colors.white),
            onPressed: () => viewModel.onPostBookmarkPressed(post['author']!),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    r,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: r.iconSize(6.0)),
          if (label.isNotEmpty) ...[
            SizedBox(width: r.spacing(1.0)),
            Text(
              label,
              style: TextStyle(
                fontSize: r.fontSize(AppFontSizes.body),
                color: Colors.white,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ],
      ),
    );
  }
}
