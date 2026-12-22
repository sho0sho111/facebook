import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  final String name;
  final String profileImage;
  final String postImage;
  final String description;

  const PostWidget({
    super.key,
    required this.name,
    required this.profileImage,
    required this.postImage,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage(profileImage),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const Text(
                      '2 hrs ago',
                      style: TextStyle(
                        color: Color(0xFF898F9C),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(description),
        ),

        const SizedBox(height: 10),

        Image.asset(
          postImage,
          width: double.infinity,
          height: 271,
          fit: BoxFit.cover,
        ),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              postAction(Icons.thumb_up_alt_outlined, 'Like'),
              postAction(Icons.mode_comment_outlined, 'Comment'),
              postAction(Icons.share_outlined, 'Share'),
              const Icon(Icons.bookmark_border),
            ],
          ),
        ),

        const Divider(
          thickness: 2,
          color: Color(0xFF898F9C),
        ),
      ],
    );
  }

  Widget postAction(IconData icon, String title) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: const Color(0xFF898F9C),
        ),
        const SizedBox(width: 5),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF898F9C),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}